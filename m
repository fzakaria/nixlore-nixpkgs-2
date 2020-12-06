From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: fix JAVA_HOME
Date: Sun, 06 Dec 2020 21:30:04 +0000
Message-ID: <106065.c739567231@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065#issuecomment-739567231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I can't reproduce this. For the parent commit of this PR (336fd6292016e41140c29b1657545071db87e6fd) I can build and run minecraft without problems:
```
$ nix-build -A minecraft
/nix/store/ndrz8jb5bjdg54102vpprd5ymm6l3v2b-minecraft-launcher-2.2.741
$ /nix/store/ndrz8jb5bjdg54102vpprd5ymm6l3v2b-minecraft-launcher-2.2.741/bin/minecraft-launcher
[1206/222512.902949:INFO:main_context.cpp(107)] CEF initialized successfully.
```

In the launcher, I hit "Play" with the latest version, which runs just fine, and I don't have any java installed globally.

Can you confirm that you tested with the exact same store path? If you get different behavior, something weird is going on. Also, let's compare `nix-info -m` output, mine is:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/etc/nixpkgs`
