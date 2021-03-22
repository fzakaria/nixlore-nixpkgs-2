From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blucontrol-wrapper: init
Date: Mon, 22 Mar 2021 00:02:23 +0000
Message-ID: <116651.rc598360700@nixpkgs.nixlore.dev>
In-Reply-To: <116651.patch.f3f852f2013a@nixpkgs.nixlore.dev>
References: <116651@nixpkgs.nixlore.dev> <116651.patch.f3f852f2013a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116651#discussion_r598360700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, makeWrapper, ghcWithPackages, packages ? (_:[]) }:
> +let
> +  blucontrolEnv = ghcWithPackages (self: [ self.blucontrol ] ++ packages self);
> +in
> +  stdenv.mkDerivation {
> +    name = "blucontrol-with-packages-${blucontrolEnv.version}";

```suggestion
    pname = "blucontrol-with-packages";
    version = blucontrolEnv.version;
```
