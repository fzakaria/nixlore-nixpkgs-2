From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: fix darwin build
Date: Wed, 12 May 2021 16:01:57 +0000
Message-ID: <122621.rc631182114@nixpkgs.nixlore.dev>
In-Reply-To: <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
References: <122621@nixpkgs.nixlore.dev> <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122621#discussion_r631182114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix b/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
> @@ -1,6 +1,11 @@
> [...]
> -stdenv.mkDerivation rec {
> +let
> +
> +  cxx = "${stdenv.cc.targetPrefix}c++";
> +  libName = "libipasirglucose4" + stdenv.targetPlatform.extensions.sharedLibrary;
> +
> +in stdenv.mkDerivation rec {
>    pname = "libipasirglucose4";

```suggestion
stdenv.mkDerivation rec {
  pname = "libipasirglucose4";
```
