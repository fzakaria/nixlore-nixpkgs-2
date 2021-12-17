From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Fri, 17 Dec 2021 14:58:19 +0000
Message-ID: <150864.rc771458583@nixpkgs.nixlore.dev>
In-Reply-To: <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev> <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#discussion_r771458583
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, cmake, fetchFromGitHub, libmysofa, zlib }:
> +
> +let version = "0.3.0";
> +in stdenv.mkDerivation {
> +  pname = "libspatialaudio";
> +  inherit version;

```suggestion
stdenv.mkDerivation rec {
  pname = "libspatialaudio";
  version = "0.3.0";
```

Keys of `rec` attrset can be referenced in other values, just like binds in `let`.
