From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: init at 0.2.5
Date: Sun, 23 Jul 2023 16:53:13 +0000
Message-ID: <244632.rc1271480242@nixpkgs.nixlore.dev>
In-Reply-To: <244632.patch.fc8f6d7fdd4d@nixpkgs.nixlore.dev>
References: <244632@nixpkgs.nixlore.dev> <244632.patch.fc8f6d7fdd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244632#discussion_r1271480242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mission-center/default.nix b/pkgs/applications/misc/mission-center/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    lockFile = ./proxy-Cargo.lock;
> +  };
> +
> +  cargoDeps = symlinkJoin {
> +    name = "cargo-vendor-dir";
> +    paths = [ cargoDepsBase cargoDepsProxy ];
> +  };
> +

```suggestion
  cargoDeps = symlinkJoin {
    name = "cargo-vendor-dir";
    paths = [
    (rustPlatform.importCargoLock {
        lockFile = ./Cargo.lock;
        outputHashes = {
         "pathfinder_canvas-0.5.0" = "sha256-k2Sj69hWA0UzRfv91aG1TAygVIuOX3gmipcDbuZxxc8=";
        };
      };)
      (rustPlatform.importCargoLock {
      lockFile = ./proxy-Cargo.lock;
      };)
    ];
  };
```
