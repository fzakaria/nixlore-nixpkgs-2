From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Mon, 03 Jan 2022 16:13:30 +0000
Message-ID: <152936.rc777569697@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777569697
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +, pulseSupport     ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
> +, sndioSupport     ? true,                                sndio         ? null
> +, udevSupport      ? stdenv.isLinux,                      udev          ? null
> +}:
> +
> +with lib;
> +let
> +  cpp-jwt-src = fetchFromGitHub {

If we're gonna devendor all submodules like this, I think we should have an update script for them. Otherwise updating the packages becomes a real pain, having to manually go through them all. I don't think that's a good idea.
