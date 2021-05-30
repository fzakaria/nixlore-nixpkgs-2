From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: version bump and allow overrides of unwrapped package
Date: Sun, 30 May 2021 10:06:11 +0000
Message-ID: <124906.rc642052104@nixpkgs.nixlore.dev>
In-Reply-To: <124906.patch.778c776ab6b9@nixpkgs.nixlore.dev>
References: <124906@nixpkgs.nixlore.dev> <124906.patch.778c776ab6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124906#discussion_r642052104
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -1,99 +1,8 @@
> -{ buildFHSUserEnv, makeDesktopItem, writeScript, stdenv, lib, requireFile, unstick,
> -  supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ] }:
> +{ stdenv, lib, buildFHSUserEnv, callPackage, makeDesktopItem, writeScript,
> +  supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ] ,
> +  unwrapped ? callPackage ./quartus.nix { inherit supportedDevices; } }:

```suggestion
{ stdenv, lib, buildFHSUserEnv, callPackage, makeDesktopItem, writeScript
, supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ]
, unwrapped ? callPackage ./quartus.nix { inherit supportedDevices; }
}:
```
