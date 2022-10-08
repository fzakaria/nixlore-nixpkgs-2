From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Sat, 08 Oct 2022 10:26:21 +0000
Message-ID: <190373.rc990623635@nixpkgs.nixlore.dev>
In-Reply-To: <190373.patch.e8743bf62d00@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev> <190373.patch.e8743bf62d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#discussion_r990623635
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/master.nix b/pkgs/applications/emulators/dolphin-emu/master.nix
> @@ -51,37 +134,51 @@ stdenv.mkDerivation rec {
> [...]
> +  };
> 
>    meta = with lib; {
>      homepage = "https://dolphin-emu.org";
>      description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ MP2E ashkitten xfix ];
> +    mainProgram = "Dolphin";

I just noticed this, but isn't the `mainProgram` supposed to be `dolphin-emu`? Or is it different on Darwin?
