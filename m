From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.protobufc: fix build
Date: Thu, 05 Jan 2023 01:01:28 +0000
Message-ID: <209107.rc1062007502@nixpkgs.nixlore.dev>
In-Reply-To: <209107.patch.f1fd3f2a5d5d@nixpkgs.nixlore.dev>
References: <209107@nixpkgs.nixlore.dev> <209107.patch.f1fd3f2a5d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209107#discussion_r1062007502
X-GitHub-Login: Et7f3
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

Couldn't you copy the full line to fix order ?

And you should first open PR and if merged use `fetchpatch` to take it here. Unless it does fix a immediate issue you didn't mentioned ?
