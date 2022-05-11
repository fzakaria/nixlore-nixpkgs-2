From: "elatov" <elatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Wed, 11 May 2022 17:43:06 +0000
Message-ID: <171991.rc870587919@nixpkgs.nixlore.dev>
In-Reply-To: <171991.rc870090942@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev> <171991.rc870090942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#discussion_r870587919
X-GitHub-Login: elatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -1,4 +1,13 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, qtbase
> +, wrapQtAppsHook
> +, wayland
> +, wayland-protocols
> +, qtwayland

@Artturin after removing that line the build fails:

```
$ head ./pkgs/tools/security/fwbuilder/default.nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, qtbase
, wrapQtAppsHook
, wayland
, wayland-protocols
}:
```

With this error:

```
$ nix-build $NIXPKGS -A fwbuilder
error: undefined variable 'qtwayland' at /data/nixpkgs/pkgs/tools/security/fwbuilder/default.nix:30:5
```
