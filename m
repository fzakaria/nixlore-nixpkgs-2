From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Tue, 07 Nov 2023 01:22:50 +0000
Message-ID: <238331.rc1384231620@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1383173498@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1383173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1384231620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,87 @@
> [...]
> +     else null;
>  
> -rec {
>    doubles = import ./doubles.nix { inherit lib; };
> +
>    parse = import ./parse.nix { inherit lib; };
> +
> +  # uncomment after 23.11 branch-off

> To be kind to external users supporting both stable and unstable, these shouldn't be made warnings until after 24.05 is branched off, and errors after 24.11 is branched off, right?

~I was actually hoping to get the `lib.warn` in before the 23.11 branch-off, since `lib.warn` is only a hard CI failure for `nixpkgs` itself.~

~Since `lib.warn` is our way of giving a heads-up to people downstream of us, anybody who has their CI set up to fail if `nixpkgs` emits a warning is basically turning anything sent across our only communication channel into breakage.  I think that's a bad choice and I don't think many users choose it (for very long).~

~So ideally I'd like to put the `lib.warn` in *before* 23.11 branch-off.~

~The timeline for the removal of these attributes is less urgent; if that needs to wait until *after* 23.11 I guess that's okay.  Keep in mind however that until these attributes are removed, we have no way to `lib.warn` on any deprecated attributes of system objects (like `isEfi`), because `removeFunctions` needs to use `lib.isFunction` and there is no way to write it which is (AFAICT) lazy enough to not emit the warning.  So any deprecations of platform attributes cause nixpkgs CI to fail.~

~Ultimately, if people really want even the `lib.warn` to wait until after 23.11, then I guess it has to wait.~

~Even though this PR has two approvals I will not merge it myself.~

Edit: oh, I see, if this PR merges as-is there is no way to write code that works and does not emit warnings on both 23.05 and the post-merge-of-this-PR tree.

Okay I will update this to account for that.
