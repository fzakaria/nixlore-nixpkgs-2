From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 7.3.1 -> 7.4.1
Date: Tue, 06 Sep 2022 15:10:49 +0000
Message-ID: <189759.rc963831950@nixpkgs.nixlore.dev>
In-Reply-To: <189759.rc962947107@nixpkgs.nixlore.dev>
References: <189759@nixpkgs.nixlore.dev> <189759.rc962947107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189759#discussion_r963831950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -23,13 +23,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Taiko2k";
>      repo = "TauonMusicBox";
>      rev = "v${version}";
> -    sha256 = "sha256-g3mRVPOXU3N+MApLaHAAIIsVuVv2GeB1Nj//8tuS0oI=";
> +    sha256 = "sha256-pat6vkxeAOsh2OmnMreBAhG3AtvrXCCusCO/N1Z4Iy4=";
> +    fetchSubmodules = true;

> And changing either one will require us to completely replace the build script with our own, which I'd like to avoid.

We can symlink the source files into where tauon expects them. Then we don't need to fiddle with the custom build script and still don't use vendored dependencies.

And we probably want to use the source like kissfft.src
