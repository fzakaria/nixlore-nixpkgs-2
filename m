From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Tue, 12 Jul 2022 06:47:15 +0000
Message-ID: <180874.rc918605007@nixpkgs.nixlore.dev>
In-Reply-To: <180874.rc917554738@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.rc917554738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r918605007
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, runCommand, lib, m4, makeWrapper }:
> +let
> +  sgrep = stdenv.mkDerivation rec {

We need a reference to the derivation output for `passthru.tests.smokeTest`. I figure one alternative would be:

```nix
passthru.tests.smokeTest = callPackage ({ sgrep }: runCommand "test-sgrep" { } ''
…
'') { };
```

… but this looked slightly clumsier than a let. Any recommendations?
