From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Fri, 05 Jan 2024 12:30:19 +0000
Message-ID: <259629.rc1442817705@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.cf88f1149cef@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.cf88f1149cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1442817705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sigrok-firmware-fx2lafw/default.nix b/pkgs/development/tools/sigrok-firmware-fx2lafw/default.nix
> @@ -1,21 +1,23 @@
> [...]
> -  version = "0.1.7";
> +  version = "unstable-2023-08-15";
>  
> -  src = fetchurl {
> -    url = "https://sigrok.org/download/source/sigrok-firmware-fx2lafw/sigrok-firmware-fx2lafw-${version}.tar.gz";
> -    sha256 = "sha256-o/RA1qhSpG4sXRmfwcjk2s0Aa8BODVV2KY7lXQVqzjs=";
> +  src = fetchgit {
> +    url = "git://sigrok.org/${pname}";

```suggestion
    url = "git://sigrok.org/sigrok-firmware-fx2lafw";
```
a change to pname likely will make this wrong
