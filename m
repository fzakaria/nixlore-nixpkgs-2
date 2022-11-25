From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Fri, 25 Nov 2022 15:50:45 +0000
Message-ID: <202698.rc1032567093@nixpkgs.nixlore.dev>
In-Reply-To: <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032567093
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, buildGoPackage, fetchurl, sqlite }:
> +
> +buildGoPackage rec {

```suggestion
buildGoModule rec {
```

`buildGoPackage` is for projects that don't have a go.mod file. honk does, so using `buildGoModule` is better.

You will need to set `vendorHash = null;`, and remove the `go/src/${goPackagePath}/` from the paths in postInstall.
