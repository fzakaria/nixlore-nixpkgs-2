From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Mon, 15 Jan 2024 21:36:30 +0000
Message-ID: <234367.rc1452756582@nixpkgs.nixlore.dev>
In-Reply-To: <234367.rc1451601909@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.rc1451601909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1452756582
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +      (builtins.filter builtins.pathExists)
> +    ];
> +    infoPaths = docPaths "info";
> +    manPaths = docPaths "man";
> +
> +    # some packages neglect to build an info dir file
> +    infoDirAddenda = stdenv.mkDerivation {
> +      inherit (stdenv) system;

Please add a comment
