From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.B4dM4n.vscode-nixpkgs-fmt: fix
Date: Thu, 03 Jun 2021 16:05:50 +0000
Message-ID: <125021.rc644926793@nixpkgs.nixlore.dev>
In-Reply-To: <125021.patch.7ff69f18350a@nixpkgs.nixlore.dev>
References: <125021@nixpkgs.nixlore.dev> <125021.patch.7ff69f18350a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125021#discussion_r644926793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -94,6 +94,13 @@ let
> [...]
>            sha256 = "sha256-vz2kU36B1xkLci2QwLpl/SBEhfSWltIDJ1r7SorHcr8=";
>          };
> +        nativeBuildInputs = [ jq ];
> +        buildInputs = [ nixpkgs-fmt ];
> +        postInstall = ''
> +          cd "$out/$installPrefix"
> +          tmp_package_json=$(mktemp)
> +          jq '.contributions.configuration.properties."nixpkgs-fmt.path" = "${nixpkgs-fmt}/bin/nixpkgs-fmt"' package.json > "$tmp_package_json" && mv "$tmp_package_json" package.json

```suggestion
          jq '.contributions.configuration.properties."nixpkgs-fmt.path" = "${nixpkgs-fmt}/bin/nixpkgs-fmt"' package.json > "$tmp_package_json"
          mv "$tmp_package_json" package.json
```
