From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Sat, 25 Mar 2023 10:42:26 +0000
Message-ID: <221851.rc1148347312@nixpkgs.nixlore.dev>
In-Reply-To: <221851.rc1148094485@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.rc1148094485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1148347312
X-GitHub-Login: Ma27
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

I think that adding even more complexity here is not feasible and IMHO it's the reviewer's job to spot such a mistake. However, we may want to rename `stdenv'` to make it more obvious. Not sure how though, I'm open for suggestions :)
