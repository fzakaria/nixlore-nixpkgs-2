From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-ndi: skip builds in hydra
Date: Mon, 05 Sep 2022 16:31:03 +0000
Message-ID: <189266.rc963044443@nixpkgs.nixlore.dev>
In-Reply-To: <189266.rc963041436@nixpkgs.nixlore.dev>
References: <189266@nixpkgs.nixlore.dev> <189266.rc963041436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189266#discussion_r963044443
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix b/pkgs/applications/video/obs-studio/plugins/obs-ndi.nix
> @@ -37,8 +37,11 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Network A/V plugin for OBS Studio";
>      homepage = "https://github.com/Palakis/obs-ndi";
> -    maintainers = with maintainers; [ jshcmpbll ];
>      license = licenses.gpl2;
> -    platforms = with platforms; linux;
> +    maintainers = with maintainers; [ jshcmpbll ];
> +    platforms = platforms.linux;
> +    hydraPlatforms = []; # "ndi" cannot be built at hydra. Ideally,

Thanks. Done.
