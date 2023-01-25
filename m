From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 15:00:05 +0000
Message-ID: <212282.rc1086750168@nixpkgs.nixlore.dev>
In-Reply-To: <212282.patch.3be7ea8c891b@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.patch.3be7ea8c891b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086750168
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pkg-config-packages.nix b/pkgs/top-level/pkg-config-packages.nix
> @@ -0,0 +1,202 @@
> +/* A set of aliases to be used in generated expressions.
> +
> +   In case of ambiguity, this will pick a sensible default.

I think we should provide all packages that match, something like one of:
```nix
pkgConfigName = [ pkg0 pkg1 ];
pkgConfigName = { inherit pkg0 pkg1; };
```
A key idea of pkg-config is that it tracks *interfaces* not implementations.
