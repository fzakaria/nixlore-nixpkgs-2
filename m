From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Mon, 13 Jul 2020 00:30:57 +0000
Message-ID: <93024.rc453383397@nixpkgs.nixlore.dev>
In-Reply-To: <93024.patch.958366942238@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.patch.958366942238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r453383397
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -1,48 +1,71 @@
> [...]
> +  version = "2.03.09";
>  
> -  src = fetchgit {
> -    url = "git://sourceware.org/git/lvm2.git";
> -    rev = "v${builtins.replaceStrings [ "." ] [ "_" ] version}";
> -    sha256 = "0jlaswf1srdxiqpgpp97j950ddjds8z0kr4pbwmal2za2blrgvbl";
> +  src = fetchurl {
> +    url = "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${version}.tgz";

Couldn't this use `mirror://kernel` or something like that?
