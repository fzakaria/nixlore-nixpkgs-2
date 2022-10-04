From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add puae retroarch core
Date: Tue, 04 Oct 2022 09:21:54 +0000
Message-ID: <194247.rc986635674@nixpkgs.nixlore.dev>
In-Reply-To: <194247.patch.fbbf9ff6df94@nixpkgs.nixlore.dev>
References: <194247@nixpkgs.nixlore.dev> <194247.patch.fbbf9ff6df94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194247#discussion_r986635674
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
> @@ -727,6 +728,18 @@ in
> [...]
>  
> +  puae = mkLibRetroCore {
> +    core = "puae";
> +    description = "Amiga emulator based on WinUAE";
> +    license = lib.licenses.gpl2Only;
> +    makefile = "Makefile";
> +    patches = fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/libretro/libretro-uae/pull/529.patch";

Use the commit instead of the PR number, otherwise this can break in the future if the PR is updated.
