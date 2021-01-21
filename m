From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Thu, 21 Jan 2021 22:17:59 +0000
Message-ID: <103288.rc562234306@nixpkgs.nixlore.dev>
In-Reply-To: <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r562234306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/wrapper.nix b/pkgs/applications/graphics/glimpse/wrapper.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, symlinkJoin, glimpse, makeWrapper, glimpsePlugins, gnome3, plugins ? null }:
> +
> +let
> +  allPlugins = lib.filter (pkg: lib.isDerivation pkg && !pkg.meta.broken or false) (lib.attrValues glimpsePlugins);
> +  selectedPlugins = if plugins == null then allPlugins else plugins;
> +  extraArgs = map (x: x.wrapArgs or "") selectedPlugins;
> +  versionBranch = stdenv.lib.versions.majorMinor glimpse.version;

```suggestion
  versionBranch = lib.versions.majorMinor glimpse.version;
```
