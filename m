From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: fix JAVA_HOME
Date: Mon, 07 Dec 2020 08:01:49 +0000
Message-ID: <106065.c739745074@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065#issuecomment-739745074
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm I can't reproduce this. For the parent commit of this PR ([336fd62](https://github.com/NixOS/nixpkgs/commit/336fd6292016e41140c29b1657545071db87e6fd)) I can build and run minecraft without problems:
> 
> ```
> $ nix-build -A minecraft
> /nix/store/ndrz8jb5bjdg54102vpprd5ymm6l3v2b-minecraft-launcher-2.2.741
> $ /nix/store/ndrz8jb5bjdg54102vpprd5ymm6l3v2b-minecraft-launcher-2.2.741/bin/minecraft-launcher
> [1206/222512.902949:INFO:main_context.cpp(107)] CEF initialized successfully.
> ```

Building from `336fd62` gives me the same store path (`/nix/store/ndrz8jb5bjdg54102vpprd5ymm6l3v2b-minecraft-launcher-2.2.741`). The launcher starts and works, but when hitting Play on minecraft 1.16.4 it fails to launch.

> In the launcher, I hit "Play" with the latest version, which runs just fine, and I don't have any java installed globally.

Did you by any chance have set a java runtime in the minecraft launcher, for the minecraft version you run? I confirmed by issue with a  clean system (no `~/.minecraft`). After downloading `1.16.4` it fails to launch. With this patch `JAVA_HOME` is set correctly and it launches.

> Can you confirm that you tested with the exact same store path? If you get different behavior, something weird is going on. Also, let's compare `nix-info -m` output, mine is:

Sure. With `nixpkgs` set to the parent commit, mine is:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre256292.296793637b2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(bart): `""`
 - channels(root): `"home-manager, nixos-21.03pre256292.296793637b2"`
 - nixpkgs: `/nix/store/1pz6mkrv78hxa8gk9jfavin0k7skqpz1-336fd6292016e41140c29b1657545071db87e6fd.tar.gz`
```

Besides the point that for me the launcher is broken without a correct `JAVA_HOME`, I feel that setting `JAVA_HOME` in the wrapper is necessary to ensure minecraft uses the JRE set by the derivation, and makes overrides work. Other java based programs (e.g. maven [1]) set `JAVA_HOME` too in their wrapper.

[1] - https://github.com/NixOS/nixpkgs/blob/336fd6292016e41140c29b1657545071db87e6fd/pkgs/development/tools/build-managers/apache-maven/builder.sh
