From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt515.qt3d: fix build on aarch64-darwin
Date: Fri, 02 Dec 2022 20:02:45 +0000
Message-ID: <204130.rc1038487335@nixpkgs.nixlore.dev>
In-Reply-To: <204130.patch.b91a56cc6111@nixpkgs.nixlore.dev>
References: <204130@nixpkgs.nixlore.dev> <204130.patch.b91a56cc6111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204130#discussion_r1038487335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qt3d.nix b/pkgs/development/libraries/qt-5/modules/qt3d.nix
> @@ -1,7 +1,10 @@
> [...]
>  
> -qtModule {
> +qtModule ({
>    pname = "qt3d";
>    qtInputs = [ qtbase qtdeclarative ];
>    outputs = [ "out" "dev" "bin" ];
> -}
> +} // lib.optionalAttrs (stdenv.isDarwin && stdenv.isAarch64) {

Please just inline this. Merging the attr is not that nice and for bigger files reduces readability quite a lot.
