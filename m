From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libmicrohttpd_0_9_70: drop
Date: Sun, 09 Oct 2022 13:03:39 +0000
Message-ID: <195217.rc990786502@nixpkgs.nixlore.dev>
In-Reply-To: <195217.patch.342e2816248a@nixpkgs.nixlore.dev>
References: <195217@nixpkgs.nixlore.dev> <195217.patch.342e2816248a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195217#discussion_r990786502
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmr-stak/default.nix b/pkgs/applications/misc/xmr-stak/default.nix
> @@ -18,11 +18,18 @@ stdenv.mkDerivation rec {
>  
>    NIX_CFLAGS_COMPILE = "-O3";
>  
> +  patches = [ (fetchpatch {
> +    name = "fix-libmicrohttpd-0-9-71.patch";
> +    url = "https://patch-diff.githubusercontent.com/raw/fireice-uk/xmr-stak/pull/2739.patch";

It's uglier, but in cases where the PR isn't merged we tend to prefer commit id reference(s) because the contents of PRs can change. In this case, probably https://github.com/fireice-uk/xmr-stak/commit/78b433bac8226c39eb9b4aa099d7a713ddef4485.patch and https://github.com/fireice-uk/xmr-stak/commit/8adb208987f5881946992ab9cd9a45e4e2a4b870.patch
