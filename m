From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.bootstrap_cmds: update to 121
Date: Wed, 27 Jan 2021 22:19:39 +0000
Message-ID: <109052.rc565677391@nixpkgs.nixlore.dev>
In-Reply-To: <109052.rc565504639@nixpkgs.nixlore.dev>
References: <109052@nixpkgs.nixlore.dev> <109052.rc565504639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109052#discussion_r565677391
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix
> @@ -3,27 +3,20 @@
>  appleDerivation {
>    nativeBuildInputs = [ yacc flex ];
>  
> +  setSourceRoot = ''
> +    sourceRoot="$pname-$version/migcom.tproj";
> +  '';

I think `cd` in `buildPhase` was just fine. It's not like we expect someone to distribute the contents of the "migcom.tproj" directory in a separate tarball/repository.
