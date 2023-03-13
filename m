From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uring: init at 0.5
Date: Mon, 13 Mar 2023 20:38:47 +0000
Message-ID: <220865.rc1134589550@nixpkgs.nixlore.dev>
In-Reply-To: <220865.patch.9452cde79eaf@nixpkgs.nixlore.dev>
References: <220865@nixpkgs.nixlore.dev> <220865.patch.9452cde79eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220865#discussion_r1134589550
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +buildDunePackage {
> +  inherit pname;
> +  inherit (param) version;
> +
> +  minimalOCamlVersion = "4.12";
> +  duneVersion = "3";
> +
> +  src = fetchFromGitHub {

Please use `fetchurl` with the following URL: https://github.com/ocaml-multicore/ocaml-uring/releases/download/v0.5/uring-0.5.tbz
This tarball in particular includes correct version information.
