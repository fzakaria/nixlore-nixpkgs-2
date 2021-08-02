From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_systemd:_remove_patchelf,_coreutils_from_native?= =?utf-8?q?BuildInputs_as_it_is_p=E2=80=A6?=
Date: Mon, 02 Aug 2021 18:56:53 +0000
Message-ID: <131482.rc681200074@nixpkgs.nixlore.dev>
In-Reply-To: <131482.rc676582095@nixpkgs.nixlore.dev>
References: <131482@nixpkgs.nixlore.dev> <131482.rc676582095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131482#discussion_r681200074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -112,10 +112,10 @@ assert withCryptsetup ->
>  let
>    wantCurl = withRemote || withImportd;
>  
> -  version = "247.6";
>  in
> -stdenv.mkDerivation {
> -  inherit version pname;
> +stdenv.mkDerivation rec {

We use rec everywhere.
