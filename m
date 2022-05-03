From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Tue, 03 May 2022 09:49:22 +0000
Message-ID: <161977.rc863625123@nixpkgs.nixlore.dev>
In-Reply-To: <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r863625123
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/HoTT/default.nix b/pkgs/development/coq-modules/HoTT/default.nix
> @@ -8,7 +8,7 @@ with lib; mkCoqDerivation {
>    release."20170921".rev    = "e3557740a699167e6adb1a65855509d55a392fa1";
>    release."20170921".sha256 = "0zwfp8g62b50vmmbb2kmskj3v6w7qx1pbf43yw0hr7asdz2zbx5v";
>  
> -  extraBuildInputs = [ autoconf automake ];
> +  buildInputs = [ autoconf automake ];

Should probably be `nativeBuildInputs` to be more consistent with what was done in #161111 (although I do not have a complete understanding of the distinction).
