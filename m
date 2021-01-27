From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.bootstrap_cmds: update to 121
Date: Wed, 27 Jan 2021 15:27:16 +0000
Message-ID: <109052.rc565400976@nixpkgs.nixlore.dev>
In-Reply-To: <109052.rc565204864@nixpkgs.nixlore.dev>
References: <109052@nixpkgs.nixlore.dev> <109052.rc565204864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109052#discussion_r565400976
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix
> @@ -3,27 +3,18 @@
> [...]
>    nativeBuildInputs = [ yacc flex ];
>  
> -  buildPhase = ''
> +  patchPhase = ''
>      cd migcom.tproj
> +
> +    # redundant file, don't know why apple not removing it.
> +    rm handler.c

Yes, we use `cc *.c` below, this file can't even be compiled, we skipped it previous to this PR too.
