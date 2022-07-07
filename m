From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdnsd: fix build
Date: Thu, 07 Jul 2022 18:01:28 +0000
Message-ID: <180526.rc916147134@nixpkgs.nixlore.dev>
In-Reply-To: <180526.patch.d61e62804a5a@nixpkgs.nixlore.dev>
References: <180526@nixpkgs.nixlore.dev> <180526.patch.d61e62804a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180526#discussion_r916147134
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pdnsd/default.nix b/pkgs/tools/networking/pdnsd/default.nix
> @@ -9,7 +9,15 @@ stdenv.mkDerivation rec {
>      sha256 = "0yragv5zk77a1hfkpnsh17vvsw8b14d6mzfng4bb7i58rb83an5v";
>    };
>  
> -  patchPhase = ''
> +  patches = [
> +    # fix build with linux headers >= 5.13
> +    (fetchpatch {
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/net-dns/pdnsd/files/pdnsd-1.2.9a-linux-5.13_build_fix.patch?id=7ce35657f269c3b7016e8940ad36e59cf06e12a4";

```suggestion
      name = "fix-build-linux-headers-gte-5.13.patch";
      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/net-dns/pdnsd/files/pdnsd-1.2.9a-linux-5.13_build_fix.patch?id=7ce35657f269c3b7016e8940ad36e59cf06e12a4";
```
