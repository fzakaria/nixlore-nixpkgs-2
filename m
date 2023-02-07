From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Tue, 07 Feb 2023 00:10:39 +0000
Message-ID: <214563.rc1098045716@nixpkgs.nixlore.dev>
In-Reply-To: <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1098045716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +let
> +  python_env = pkgs.python3.withPackages
> +    (p: with p; [ bottle waitress selenium func-timeout requests websockets xvfbwrapper webtest ]);
> +in
> +stdenv.mkDerivation
> +rec {
> +
> +  pname = "flaresolverr";

```suggestion
{ lib, stdenv, python3 }:

let
  python_env = pkgs.python3.withPackages
    (p: with p; [ bottle waitress selenium func-timeout requests websockets xvfbwrapper webtest ]);
in
stdenv.mkDerivation rec {
  pname = "flaresolverr";
```
