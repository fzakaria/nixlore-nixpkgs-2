From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Tue, 03 Aug 2021 15:55:26 +0000
Message-ID: <132420.rc681893052@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681893052
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, uhk-agent, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  pname = "uhk-udev-rules";
> +  version = lib.getVersion uhk-agent;
> +  inherit (uhk-agent);
> +  dontBuild = true;
> +  dontUnpack = true;

```suggestion
  dontUnpack = true;
  dontBuild = true;
```

Per `nixpkgs-hammer`
```
warning: attribute-ordering
The attribute “dontUnpack” should preferably come before “dontBuild” attribute among attributes for disabling on-by-default phases in the expression.
```
