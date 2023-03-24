From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Fri, 24 Mar 2023 21:58:53 +0000
Message-ID: <221851.rc1148094485@nixpkgs.nixlore.dev>
In-Reply-To: <221851.patch.9f2b4357c144@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.patch.9f2b4357c144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1148094485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -14,17 +14,28 @@ let
> [...]
>    let
>      atLeast = lib.versionAtLeast version;
> +    olderThan = lib.versionOlder version;
>      lz4Enabled = atLeast "14";
>      zstdEnabled = atLeast "15";
> 
> -  in stdenv.mkDerivation rec {
> +    stdenv' = if jitSupport then llvmPackages.stdenv else stdenv;

Can we avoid stdenv'? I see this as a common mistake for future changes
