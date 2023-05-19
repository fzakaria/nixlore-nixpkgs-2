From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Fri, 19 May 2023 20:17:08 +0000
Message-ID: <219156.rc1199336271@nixpkgs.nixlore.dev>
In-Reply-To: <219156.rc1199166486@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev> <219156.rc1199166486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#discussion_r1199336271
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcsx2/default.nix b/pkgs/applications/emulators/pcsx2/default.nix
> @@ -1,90 +1,111 @@
> [...]
> +
> +    zip -jq $out/bin/resources/cheats_ni.zip ${cheats}/cheats_ni/*
> +    zip -jq $out/bin/resources/cheats_ws.zip ${cheats}/cheats_ws/*
>    '';
>  
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +      ffmpeg # It's loaded with dlopen

It's used here: https://github.com/PCSX2/pcsx2/blob/8de0eb3c063668493a316da95e6a5c2c56840253/pcsx2/GS/GSCapture.cpp#L219.
They plan to change it: `https://github.com/PCSX2/pcsx2/issues/8624`.
