From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.bootstrap_cmds: update to 121
Date: Wed, 27 Jan 2021 15:31:21 +0000
Message-ID: <109052.rc565404308@nixpkgs.nixlore.dev>
In-Reply-To: <109052.rc565205742@nixpkgs.nixlore.dev>
References: <109052@nixpkgs.nixlore.dev> <109052.rc565205742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109052#discussion_r565404308
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix
> @@ -3,27 +3,18 @@
>  appleDerivation {
>    nativeBuildInputs = [ yacc flex ];
>  
> -  buildPhase = ''
> +  patchPhase = ''
>      cd migcom.tproj

I could use `postPatch`. But setting `sourceRoot` it's little complicated, it has a parent dir `bootstrap_cmds-121`, but our version now is `121-macos-11.0.1`, we need to squeeze out `121`, while `cd` will be easy.
