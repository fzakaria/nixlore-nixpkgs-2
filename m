From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Thu, 07 Oct 2021 19:42:01 +0000
Message-ID: <140847.rc724479698@nixpkgs.nixlore.dev>
In-Reply-To: <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev> <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#discussion_r724479698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ./time-ghc-modules $out/bin/time-ghc-modules
> +    wrapProgram $out/bin/time-ghc-modules --prefix PATH : ${lib.makeBinPath [ sqlite python3 coreutils findutils gnused ]}
> +
> +    mkdir -p $out/bin/scripts
> +    cp ./scripts/process $out/bin/scripts/process
> +
> +    mkdir -p $out/bin/dist

bin should not contain directories, only executables.
