From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sat, 25 Jun 2022 21:19:37 +0000
Message-ID: <178880.rc906725210@nixpkgs.nixlore.dev>
In-Reply-To: <178880.rc906712523@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev> <178880.rc906712523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#discussion_r906725210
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

> > `pull/8191` makes it clear that this has not yet been committed.
> 
> and will break if you push to the branch or rebase it.

Only if the actual diff changes.
`fetchpatch` normalises before checksumming, so merely amending the commit message or rebasing where the changed file did not change will still result in the same output.

> it is convention that especial for CVE fixes the comment is put before the patch which might be vendored or fetched.
> 
> > If you strongly prefer a commit hash to a PR number, I'll wait for upstream to merge to be able to use their genuine commit hash.
> 
> It must be some hash. Using only the PR number is not allowed. If it is merged or not does not really matter. Even https://github.com/keepassxreboot/keepassxc/pull/8191/commits/4e0a2cd39ddbdb30b9308494381e6fb494ca8481.patch is allowed which redirects to what I suggested.

`git grep -E '/pull/[0-9]+\.(diff|patch)'` made the impression on me that this is in fact allowed in nixpkgs.

I like the `pull/.../commit/...` link. thanks.
