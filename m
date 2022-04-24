From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prboom-plus: init at 2.6.2
Date: Sun, 24 Apr 2022 15:32:07 +0000
Message-ID: <170092.rc857143626@nixpkgs.nixlore.dev>
In-Reply-To: <170092.patch.ded34c9cb000@nixpkgs.nixlore.dev>
References: <170092@nixpkgs.nixlore.dev> <170092.patch.ded34c9cb000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170092#discussion_r857143626
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prboom-plus/default.nix b/pkgs/games/prboom-plus/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildInputs = [
> +    SDL2
> +    SDL2_mixer
> +    SDL2_image
> +    SDL2_net
> +    fluidsynth
> +    soundfont-fluid

Since we're directly using the soundfont's path below in `prePatch` we shouldn't need this in `buildInputs`, see this section of the [manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-cross-dependency-implementation) for more information. These are essentially just used for linking, but since we need to do this manually it won't affect anything.
