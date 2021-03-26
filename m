From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Fri, 26 Mar 2021 13:09:22 +0000
Message-ID: <117545.rc602275988@nixpkgs.nixlore.dev>
In-Reply-To: <117545.r622120631@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.r622120631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602275988
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uwuify/default.nix b/pkgs/tools/text/uwuify/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, rustPlatform, ... }:

Please avoid using `...` in derivations, we prefer to explicitly specify everything we want to hand through to the derivation. (Exception exist of course)

```suggestion
{ lib, fetchFromGitHub, rustPlatform, stdenv, libiconv }:
```

See below for explanation.
