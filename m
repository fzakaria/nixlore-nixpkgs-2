From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 16 Jun 2023 15:48:29 +0000
Message-ID: <231951.rc1232422656@nixpkgs.nixlore.dev>
In-Reply-To: <231951.r1483800805@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.r1483800805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1232422656
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/stub.nix b/pkgs/tools/system/lanzaboote/stub.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-Fb5TeRTdvUlo/5Yi2d+FC8a6KoRLk2h1VE0/peMhWPs=";
> +  };
> +
> +  sourceRoot = "source/rust/stub";
> +
> +  cargoLock = {
> +    lockFile = ./Cargo-stub.lock;
> +  };

The lock file does not seem to contain any git dependencies and so does `Cargo-tool.lock`. Could we leave them out of tree? Not a fan of unnecessary bloating in-tree lock files.
