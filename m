From: "jhollowe" <jhollowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add devcontainer config
Date: Sun, 31 Mar 2024 03:25:40 +0000
Message-ID: <211063.rc1545531711@nixpkgs.nixlore.dev>
In-Reply-To: <211063.patch.227c0926cf9d@nixpkgs.nixlore.dev>
References: <211063@nixpkgs.nixlore.dev> <211063.patch.227c0926cf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211063#discussion_r1545531711
X-GitHub-Login: jhollowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.devcontainer/devcontainer.json b/.devcontainer/devcontainer.json
> @@ -0,0 +1,12 @@
> +{
> +  "name": "nixpkgs",
> +  "image": "mcr.microsoft.com/devcontainers/universal:2-linux",
> +  "features": {
> +    "ghcr.io/devcontainers/features/nix:1": {
> +      "multiUser": false
> +    }
> +  },

It would be nice to add VS Code settings to set up Nix-specific IDE extensions.

```json
	"customizations": {
		"vscode": {
			"extensions": [
				"bbenoist.Nix",
				"jnoortheen.nix-ide"
			],
			"settings": {
				"nix.formatterPath": "nixpkgs-fmt",
				"nix.enableLanguageServer": true,
				"nix.serverPath": "nixd"
			}
		}
	},
```
