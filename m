From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 16 Jun 2023 17:59:10 +0000
Message-ID: <231951.rc1232566783@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1232422656@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1232422656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1232566783
X-GitHub-Login: ElvishJerricco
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

I don't think we're allowed to `readFile` from derivation outputs in nixpkgs, are we? Even if it's a fixed-output-derivation? Because that results in needing to perform a build (fetch the source) just to eval the `buildRustPackage` derivation.

EDIT: Plus I tend to think it's a good idea to be able to update dependencies from nixpkgs, without having to go through a merge process on the out-of-tree repo.
