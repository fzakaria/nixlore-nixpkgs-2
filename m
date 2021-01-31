From: "kf5grd" <kf5grd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 18:35:00 +0000
Message-ID: <111405.rc567465639@nixpkgs.nixlore.dev>
In-Reply-To: <111405.patch.be212428d381@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.patch.be212428d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567465639
X-GitHub-Login: kf5grd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gomacro";
> +  rev = "b4c3ab9b218fd12f22759354f4f3e37635828d1f";
> +  version = "20210131-${lib.strings.substring 0 7 rev}";

I'm not 100% sure I did this correctly. I verified this works, but would it be preferred to do something like
```nix
let
    rev = "b4c3ab9b218fd12f22759354f4f3e37635828d1f";
in
buildGoModule rec {
    pname = "gomacro";
    version = "20210131-${lib.strings.substring 0 7 rev}";
```
...etc

@fabaff @SuperSandro2000
