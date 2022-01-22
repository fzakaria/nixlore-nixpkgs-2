From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.manta: add completion
Date: Sat, 22 Jan 2022 19:59:18 +0000
Message-ID: <155921.rc790179448@nixpkgs.nixlore.dev>
In-Reply-To: <155921.patch.75902bb87339@nixpkgs.nixlore.dev>
References: <155921@nixpkgs.nixlore.dev> <155921.patch.75902bb87339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155921#discussion_r790179448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -199,6 +199,25 @@ let
>        '';
>      };
>  
> +    manta = super.manta.override {
> +      nativeBuildInputs = [ pkgs.nodejs-12_x pkgs.nodePackages.json ];

```suggestion
      nativeBuildInputs = with pkgs; [ nodejs-12_x nodePackages.json installShellFiles ];
```
