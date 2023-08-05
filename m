From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Sat, 05 Aug 2023 18:39:00 +0000
Message-ID: <239254.rc1285107539@nixpkgs.nixlore.dev>
In-Reply-To: <239254.patch.b881156cec7b@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev> <239254.patch.b881156cec7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#discussion_r1285107539
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -1,5 +1,10 @@
> -{ lib, stdenv, fetchFromGitHub, jdk, gradle_7, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:
> +{ lib, stdenv, fetchFromGitHub, openjdk, openjfx, gradle_7, makeDesktopItem, perl, writeText, makeWrapper }:
>  let
> +  jdk = openjdk.override (lib.optionalAttrs stdenv.isLinux {
> +    enableJavaFX = true;
> +    openjfx = openjfx.override { withWebKit = true; };
> +  });
> +

Is there some convention/rule when to put the overrides in `all-packages.nix` and when to use `let` to define an overriden package in the file itself?
I think I've seen both used in nixpkgs and also thought a bit about this when using the form with overrides when I did the PR so I'd be interested in the reasoning on this. My reasoning for not using let was that I've often had the problem that something in nixpkgs broke and the override to fix it was "hidden" inside a let block, so instead of just overriding the package in my shell.nix or system config, I had to work from a nixpkgs fork until the fix was upstreamed. (Example: if I nixpkgs would remove/rename the `withWebKit` option from openjfx, it is not possible to do an override.)

I'm fine with either way, just trying to understand if (and ideally why) I should adapt that for future PRs. As a very infrequent contributor it's often difficult to only imitate the good/up-to-date parts of the code and follow the current style.
