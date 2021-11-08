From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add UHK agent v1.5.16
Date: Mon, 08 Nov 2021 19:08:47 +0000
Message-ID: <144781.rc745015703@nixpkgs.nixlore.dev>
In-Reply-To: <144781.patch.0978f42045fe@nixpkgs.nixlore.dev>
References: <144781@nixpkgs.nixlore.dev> <144781.patch.0978f42045fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144781#discussion_r745015703
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uhk-agent/default.nix b/pkgs/tools/misc/uhk-agent/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, bash, appimage-run }:
> +let
> +  uhk-agent-bin = stdenv.mkDerivation rec {
> +    pname = "uhk-agent-bin";
> +    version = "1.5.16";
> +    src = builtins.fetchurl {

```suggestion
{ lib, stdenv, fetchurl, bash, appimage-run }:
let
  uhk-agent-bin = stdenv.mkDerivation rec {
    pname = "uhk-agent-bin";
    version = "1.5.16";
    src = fetchurl {
```
The fixed-output derivation fetcher should not be preferred over the builtin. Note that this is why the CI is complaining
