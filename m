From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Fri, 22 Sep 2023 14:51:36 +0000
Message-ID: <230588.rc1334488875@nixpkgs.nixlore.dev>
In-Reply-To: <230588.rc1334294197@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev> <230588.rc1334294197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#discussion_r1334488875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1204,6 +1204,48 @@ let
> [...]
> +    The nix file must contain a function that returns a module. A module may
> +    itself be a function. See the example below.
> +
> +    This function does not add support for deduplication and `disabledModules`,
> +    although that could be achieved by wrapping the returned module. The reason
> +    for this is that second argument of `importApply` may not be the same for
> +    different invocations of `importApply`. Hence, the file name may not be a
> +    key.

Deduplication currently can't produce its own error message, which I think would be the best behavior in such a case.

The current behavior is _not_ to add a key and let the duplicated config report itself as an error (hopefully, and with potential for confusion).

The "obvious" change is to set a key, but that will make the deduplication silently pick one. This would be ok as long as they are exactly equal, but we don't know that for sure because the scope might be different.

To make deduplication capable of reporting errors, it needs two keys
- One key for how we humans tend to recognize the module - a relatively simple key that matches all instances of the module. Let's call this the nominal key. The value may be similar to `file`, except it has meaning beyond use in error messages.
- Another key to distinguish instances of the nominally same module. Let's call this the disambiguation key. This should encompass the module's scope. We have some choice here:
   - Create a unique token based on pointer equality, similar to https://github.com/NixOS/nixpkgs/pull/182320. Ugly. Should be considered an evaluator implementation detail. (e.g. GHC does not rely on pointer equality alone, as a paralellism optimization)
   - Let the module author declare this key. It'd be optional - in case the module author cares (do they?)
   - The degenerate extremes:
     - Actually not use a key for this but assume that duplicates are mistakes. Does not support diamond shaped imports. Not viable.
     - Use the nominal key (status quo - no error detection - not a solution)
   - Have some new mechanism that uniquely identifies the manner in which a file is invoked (kinda out there but touches on cached+pure eval primop)
