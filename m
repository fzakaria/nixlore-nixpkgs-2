From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_systemd:_remove_patchelf,_coreutils_from_native?= =?utf-8?q?BuildInputs_as_it_is_p=E2=80=A6?=
Date: Mon, 26 Jul 2021 13:01:56 +0000
Message-ID: <131482.rc676582095@nixpkgs.nixlore.dev>
In-Reply-To: <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
References: <131482@nixpkgs.nixlore.dev> <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131482#discussion_r676582095
X-GitHub-Login: andir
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

I don't think this is a positive change at all. We introduce a very large `rec set` here because of what exactly? We are using it at various places within the file and let expressions sounds like the perfect use case for this.
