From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.protobufc: fix build
Date: Thu, 05 Jan 2023 01:10:51 +0000
Message-ID: <209107.rc1062011332@nixpkgs.nixlore.dev>
In-Reply-To: <209107.rc1062007502@nixpkgs.nixlore.dev>
References: <209107@nixpkgs.nixlore.dev> <209107.rc1062007502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209107#discussion_r1062011332
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobufc/default.nix b/pkgs/development/libraries/protobufc/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-TJCLzxozuZ8ynrBQ2lKyk03N+QA/lbOwywUjDUdTlbM=";
>    };
>  
> +  postPatch = ''
> +    sed -i 's,-lprotoc,-lprotoc -lprotobuf,' Makefile.am

Full line is:
```
→       -lprotoc
```
(arrow denotes tab symbol). I think I would make this patch even more brittle if I include `\t' into sed command.
