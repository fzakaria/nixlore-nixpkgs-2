From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: Add postInstall option
Date: Tue, 18 May 2021 19:31:11 +0000
Message-ID: <123469.rc634688983@nixpkgs.nixlore.dev>
In-Reply-To: <123469.patch.3c4c1b9b457a@nixpkgs.nixlore.dev>
References: <123469@nixpkgs.nixlore.dev> <123469.patch.3c4c1b9b457a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123469#discussion_r634688983
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -1,5 +1,7 @@
> -{ buildFHSUserEnv, makeDesktopItem, writeScript, stdenv, lib, requireFile, unstick,
> -  supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ] }:
> +{ buildFHSUserEnv, makeDesktopItem, writeScript, stdenv, lib, requireFile, unstick
> +, supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ]
> +, postInstall ? ""

I would prefer some more structured options here. For example, your suggested change could have:

- `disableCCompiler = true`
- `platforms = [ "twentynm" ]`

I don't know which parts of Quartus can be removed in this way, so I'll leave it to you to design a good interface here.
