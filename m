From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: fix wrapper tests and building for darwin on staging-next
Date: Mon, 21 Dec 2020 17:34:51 +0000
Message-ID: <107336.rc546837391@nixpkgs.nixlore.dev>
In-Reply-To: <107336.patch.708cb80df84d@nixpkgs.nixlore.dev>
References: <107336@nixpkgs.nixlore.dev> <107336.patch.708cb80df84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107336#discussion_r546837391
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -154,6 +153,7 @@ stdenv.mkDerivation {
>          local dst="$1"
>          local wrapper="$2"
>          export prog="$3"
> +        export isdarwin="${toString targetPlatform.isDarwin or false}"

As I almost expected, this does not work, the substitution is not performed in the wrapper script.

Nevermind, was checking the wrong store file… working as expected,
```
if [[ "" = "1" ]]; then
    setDynamicLinker=0
fi
```
in the wrapper on my linux system.
