From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: init at 4.2.2
Date: Sun, 20 Sep 2020 12:00:05 +0000
Message-ID: <98204.rc491684557@nixpkgs.nixlore.dev>
In-Reply-To: <98204.patch.090cc5d6ea54@nixpkgs.nixlore.dev>
References: <98204@nixpkgs.nixlore.dev> <98204.patch.090cc5d6ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98204#discussion_r491684557
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, makeWrapper, jetbrains }:

What if someone would like to make bluej use a different jdk? How complicated would it be to override it? How about using `jdk` as an argument here, and put in all-packages.nix this:

```nix
bluej = callPackage ../path {
  jdk = jetbrains.jdk;
};
```
