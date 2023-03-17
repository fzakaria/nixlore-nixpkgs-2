From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Fri, 17 Mar 2023 00:56:45 +0000
Message-ID: <221531.rc1139506047@nixpkgs.nixlore.dev>
In-Reply-To: <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1139506047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -74,43 +66,40 @@ stdenv.mkDerivation rec {
> [...]
> -  + ''
> -     runHook postInstall
> +    mkdir -p $out/bin/
> +    cp BQN -t $out/bin/
> +    # note guard condition for case-insensitive filesystems
> +    [ -e $out/bin/bqn ] || ln -s $out/bin/BQN $out/bin/bqn
> +    [ -e $out/bin/cbqn ] || ln -s $out/bin/BQN $out/bin/cbqn
> +  '' + lib.optionalString enableLibcbqn ''

Useless edit (except the indentation). Revert.
