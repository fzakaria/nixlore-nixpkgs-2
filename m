From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sat, 25 Jun 2022 19:56:54 +0000
Message-ID: <178880.rc906718707@nixpkgs.nixlore.dev>
In-Reply-To: <178880.rc906712523@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev> <178880.rc906712523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#discussion_r906718707
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -57,6 +58,11 @@ stdenv.mkDerivation rec {
>    NIX_LDFLAGS = optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
>  
>    patches = [
> +    (fetchpatch {
> +      # autostart: Linux: Exec= filename not absolute path
> +      url = "https://github.com/keepassxreboot/keepassxc/pull/8191.patch";

`pull/8191` makes it clear that this has not yet been committed.
`commit/4e0a2cd...` only works because GitHub makes commits available across repositories, even when my `4e0a2cd` has not yet been committed to `keepassxreboot/keepassxc` proper.

I've also put the comment inside the `fetchpatch` block because it
a) is immediately concerned about/attached to the following `url = ...` line (that's the title of the PR, hence using `pull/8191` and not a commit),
b) provides slightly better ergonomics for future hackers removing this patch on the next update (`da(` in vim conveniently zaps the entire block regardless of where the cursor is inside the parentheses).

If you strongly prefer a commit hash to a PR number, I'll wait for upstream to merge to be able to use their genuine commit hash.
