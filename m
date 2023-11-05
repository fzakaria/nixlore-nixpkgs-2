From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Sun, 05 Nov 2023 17:27:25 +0000
Message-ID: <251858.rc1382614081@nixpkgs.nixlore.dev>
In-Reply-To: <251858.rc1373394049@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev> <251858.rc1373394049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#discussion_r1382614081
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +          "tauri-plugin-log-0.1.0" = "sha256-Ei0j7UNzsK45c8fEV8Yw3pyf4oSG5EYgLB4BRfafq6A=";
> +        };
> +      };
> +
> +      # Workaround:
> +      #   The `tauri` dependency features on the `Cargo.toml` file does not match the allowlist defined under `tauri.conf.json`.
> +      #   Please run `tauri dev` or `tauri build` or add the `updater` feature.
> +      patches = [ ./add-tauri-updater-feature.patch ];

Not really, upstream is not interested in fixing it: loft-sh/devpod#648

I added a comment about it.

As Tauri gets more popular, it might become worth adding proper support for it in nixpkgs, it could just be about adding flexibility around what build command is used in `buildRustPackage`
