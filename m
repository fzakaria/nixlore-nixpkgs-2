From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Tue, 26 Sep 2023 22:59:23 +0000
Message-ID: <230588.rc1337859784@nixpkgs.nixlore.dev>
In-Reply-To: <230588.rc1334294197@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev> <230588.rc1334294197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#discussion_r1337859784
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

Relevant issue:
- https://github.com/NixOS/nixpkgs/issues/215496
