From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdata: add security patch from Debian
Date: Sun, 30 May 2021 01:43:52 +0000
Message-ID: <124713.rc642004813@nixpkgs.nixlore.dev>
In-Reply-To: <124713.patch.1b77912d10ba@nixpkgs.nixlore.dev>
References: <124713@nixpkgs.nixlore.dev> <124713.patch.1b77912d10ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124713#discussion_r642004813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdata/default.nix b/pkgs/development/libraries/getdata/default.nix
> @@ -7,6 +7,11 @@ stdenv.mkDerivation rec {
>      sha256 = "18xbb32vygav9x6yz0gdklif4chjskmkgp06rwnjdf9myhia0iym";
>    };
>  
> +  patches = [ (fetchpatch {
> +    url = "https://sources.debian.org/data/main/libg/libgetdata/0.10.0-10/debian/patches/CVE-2021-20204.patch";
> +    sha256 = "1lvp1c2pkk9kxniwlvax6d8fsmjrkpxawf71c7j4rfjm6dgvivzm";
> +  })];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://sources.debian.org/data/main/libg/libgetdata/0.10.0-10/debian/patches/CVE-2021-20204.patch";
      sha256 = "1lvp1c2pkk9kxniwlvax6d8fsmjrkpxawf71c7j4rfjm6dgvivzm";
    })
  ];
```
