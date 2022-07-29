From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Fri, 29 Jul 2022 18:15:36 +0000
Message-ID: <181536.rc933513132@nixpkgs.nixlore.dev>
In-Reply-To: <181536.patch.f6ee60dde4a0@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev> <181536.patch.f6ee60dde4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#discussion_r933513132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -1,4 +1,14 @@
> [...]
> +, guileSupport ? false, guile
> +# avoid guile depend on bootstrap to prevent dependency cycles
> +, inBootstrap ? false
> +, pkg-config
> +, gnumake
> +}:
> +
> +let guileEnabled = guileSupport && !inBootstrap; in

```suggestion
let
  guileEnabled = guileSupport && !inBootstrap;
in
```
