From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.protobufc: fix build
Date: Thu, 05 Jan 2023 01:14:15 +0000
Message-ID: <209107.rc1062012883@nixpkgs.nixlore.dev>
In-Reply-To: <209107.rc1062007502@nixpkgs.nixlore.dev>
References: <209107@nixpkgs.nixlore.dev> <209107.rc1062007502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209107#discussion_r1062012883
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

For some reason, `msmtp` build-depends on `protobufc`, so to fix _and_ merge fix for `pkgsStatic.msmtp` I have to fix _and_ merge `protobufc` for which I have no use. 

I am okay with making patch for upstream and `fetchpatch`'ing it, though. I'd rather not wait when and if upstream merges it, though.
