From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Sun, 27 Aug 2023 18:23:17 +0000
Message-ID: <245340.rc1306704141@nixpkgs.nixlore.dev>
In-Reply-To: <245340.rc1276732460@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.rc1276732460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1306704141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/console.nix b/pkgs/applications/editors/jupyter/console.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +let
> +  mkConsole = {
> +    definitions ? jupyter-kernel.default
> +    , kernel ? null
> +  }:
> +    let

let ins themselves are recursive so we could just flatten this
