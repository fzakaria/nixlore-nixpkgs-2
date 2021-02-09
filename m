From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merge-request-notifier: init at 1.7.0
Date: Tue, 09 Feb 2021 00:26:48 +0000
Message-ID: <89203.rc572474505@nixpkgs.nixlore.dev>
In-Reply-To: <89203.patch.6dec37295da0@nixpkgs.nixlore.dev>
References: <89203@nixpkgs.nixlore.dev> <89203.patch.6dec37295da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89203#discussion_r572474505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/merge-request-notifier/default.nix b/pkgs/applications/version-management/merge-request-notifier/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchurl, atomEnv, at-spi2-core, xlibs, gnutar, lib }:
> +let
> +  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
> +in stdenv.mkDerivation rec {
> +  version = "1.7.0";
> +  name = "merge-request-notifier";
> +  src = fetchurl {
> +    url = "https://github.com/codecentric/merge-request-notifier/releases/download/v1.7.0/merge-request-notifier-${version}.tar.xz";

```suggestion
    url = "https://github.com/codecentric/merge-request-notifier/releases/download/v${version}/merge-request-notifier-${version}.tar.xz";
```
