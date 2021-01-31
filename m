From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 08:30:14 +0000
Message-ID: <111405.rc567388298@nixpkgs.nixlore.dev>
In-Reply-To: <111405.patch.be212428d381@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.patch.be212428d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567388298
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gomacro";
> +  version = "2.7";

Technically this package is "post 2.7" thus I would mention it somehow. In this case I would to do something like this:

```suggestion
  version = "20210131-${lib.strings.substring 0 7 rev}";
  rev = "b4c3ab9b218fd12f22759354f4f3e37635828d1f";
```

Using a date make it easy for a human to get if the package is up-to-date or not. Adding a part of the hash allows one to go directly to the state in the source which was used. 

There are other approaches of course, e. g. using `unstable` and a like.
