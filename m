From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx: wrap with xmodmap in PATH
Date: Tue, 02 Mar 2021 16:10:05 +0000
Message-ID: <114782.rc585699787@nixpkgs.nixlore.dev>
In-Reply-To: <114782.patch.8813b5a19141@nixpkgs.nixlore.dev>
References: <114782@nixpkgs.nixlore.dev> <114782.patch.8813b5a19141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114782#discussion_r585699787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx/unwrapped.nix b/pkgs/tools/inputmethods/fcitx/unwrapped.nix
> @@ -68,7 +68,12 @@ stdenv.mkDerivation rec {
>      patchShebangs cmake/
>    '';
>  
> -  nativeBuildInputs = [ cmake extra-cmake-modules intltool pkg-config pcre ];
> +  postInstall = ''

Ideally postInstall comes after cmakeFlags.
