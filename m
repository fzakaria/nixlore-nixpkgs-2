From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Mon, 07 Nov 2022 02:29:50 +0000
Message-ID: <199231.rc1014955083@nixpkgs.nixlore.dev>
In-Reply-To: <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1014955083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go2tv/default.nix b/pkgs/applications/video/go2tv/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, buildGoModule, fetchFromGitHub, xorg, libglvnd, pkg-config, withGui ? true }:
> +
> +buildGoModule rec {
> +  pname = if withGui then "go2tv" else "go2tv-lite";

```suggestion
  pname = "go2tv" + lib.optionalString (!withGui) "-lite";
```
