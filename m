From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 05 Nov 2021 19:50:41 +0000
Message-ID: <144772.rc743937724@nixpkgs.nixlore.dev>
In-Reply-To: <144772.r799271553@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.r799271553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r743937724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/core.nix b/pkgs/development/embedded/arduino/arduino-core/core.nix
> @@ -0,0 +1,248 @@
> [...]
> +  teensy_architecture =
> +    if stdenv.hostPlatform.isx86_32 then "linux32"
> +    else if stdenv.hostPlatform.isx86_64 then "linux64"
> +    else if stdenv.hostPlatform.isAarch64 then "linuxaarch64"
> +    else if stdenv.hostPlatform.isAarch32 then "linuxarm"
> +    else throw "${stdenv.hostPlatform.system} is not supported in teensy";
> +
> +

```suggestion
    else throw "${stdenv.hostPlatform.system} is not supported in teensy";

```
