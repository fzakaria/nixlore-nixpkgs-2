From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 16:03:44 +0000
Message-ID: <192265.rc976707094@nixpkgs.nixlore.dev>
In-Reply-To: <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r976707094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -64,4 +64,43 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +            sha256 = "sha256-N3hGPyp9wvb7jjpaFLJcdNIRyLvegjAe+MiV2aMS1nE=";
> +
> +        };
> +    };
> +    updateScript = writeShellScript "update-bun" ''
> +      set -o errexit
> +      export PATH="${lib.makeBinPath [ curl jq common-updater-scripts ]}"
> +      NEW_VERSION=$(curl -s https://api.github.com/oven-sh/bun/release | jq ".[1].tag_name" --raw-output)

The URL gives me 404.
