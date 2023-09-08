From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Fri, 08 Sep 2023 02:12:37 +0000
Message-ID: <245340.rc1319275888@nixpkgs.nixlore.dev>
In-Reply-To: <245340.patch.0342a5194b62@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.patch.0342a5194b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1319275888
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/console.nix b/pkgs/applications/editors/jupyter/console.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +let
> +  mkConsole = {
> +    definitions ? jupyter-kernel.default
> +    , kernel ? null
> +  }:
> +    (python3.buildEnv.override {
> +      extraLibs = [ python3.pkgs.jupyter_console ];

```suggestion
      extraLibs = [ python3.pkgs.jupyter-console ];
```
Sorry, I renamed it recently.
