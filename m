From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Fri, 17 Mar 2023 00:55:46 +0000
Message-ID: <221531.rc1139505217@nixpkgs.nixlore.dev>
In-Reply-To: <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1139505217
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -74,43 +66,40 @@ stdenv.mkDerivation rec {
>    '' + (if genBytecode then ''
>      ${bqn-path} ./build/genRuntime ${mbqn-source} build/bytecodeLocal/
>    '' else ''
> -    cp ${cbqn-bytecode-files}/src/gen/{compiles,explain,formatter,runtime0,runtime1,src} build/bytecodeLocal/gen/
> -  '')
> -  + lib.optionalString enableReplxx ''
> +    cp ${cbqn-bytecode-submodule}/gen/{compiles,explain,formatter,runtime0,runtime1,src} build/bytecodeLocal/gen/
> +  '') + lib.optionalString enableReplxx ''

Useless edit. Revert.
