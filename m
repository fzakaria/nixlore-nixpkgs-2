From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Sat, 28 Nov 2020 02:46:06 +0000
Message-ID: <105004.rc531825232@nixpkgs.nixlore.dev>
In-Reply-To: <105004.rc530920788@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.rc530920788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r531825232
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -0,0 +1,113 @@
> [...]
> +
> +There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
> +
> +**Nix expression for a Qt package (default.nix)**
> +
> +```nix
> +{ mkDerivation, lib, qtbase }: #1
> +mkDerivation { #2

Awesome I figured it out.

If you want to put in line docbook stuff and it is stripping it like above you can do the following to stop it stripping the tags:
````
```{=docbook}
docbook markdown here
```
````
