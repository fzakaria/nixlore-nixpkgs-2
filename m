From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Wed, 25 Jan 2023 13:11:54 +0000
Message-ID: <210477.rc1086623010@nixpkgs.nixlore.dev>
In-Reply-To: <210477.patch.69f53fac1f41@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.patch.69f53fac1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1086623010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, pkgs, libsForQt5 }:
> +let
> +  packages = self: with self; {

Letś get rid of "`with`'s that  no one knows how it works":

```suggestion
  packages = self:
  let
    inherit (self) callPackage;
  in {
```
