From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc, libiconv: use pname and version
Date: Tue, 11 May 2021 15:45:45 +0000
Message-ID: <122522.rc630301868@nixpkgs.nixlore.dev>
In-Reply-To: <122522.patch.77e97ac4cac8@nixpkgs.nixlore.dev>
References: <122522@nixpkgs.nixlore.dev> <122522.patch.77e97ac4cac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122522#discussion_r630301868
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -50,7 +50,7 @@ assert withLinuxHeaders -> linuxHeaders != null;
>  assert withGd -> gd != null && libpng != null;
>  
>  stdenv.mkDerivation ({
> -  inherit version;
> +  version = version + patchSuffix;

Potentially this breaks downstream usage of the version attribute — it should be fine though if `lib.version*` was used.
