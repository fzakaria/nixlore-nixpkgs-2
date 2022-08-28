From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: enable 32bit support
Date: Sun, 28 Aug 2022 20:56:31 +0000
Message-ID: <188699.rc956780800@nixpkgs.nixlore.dev>
In-Reply-To: <188699.rc956778381@nixpkgs.nixlore.dev>
References: <188699@nixpkgs.nixlore.dev> <188699.rc956778381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188699#discussion_r956780800
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
> @@ -22,8 +23,27 @@ stdenv.mkDerivation rec {
>      hash = "sha256-yaN0am24p9gC+s64Rop+jQ3952UOtZund/KttnVxP48=";
>    };
>  
> +  cmakeFlags = lib.optionals stdenv.isi686 [
> +    "-DBUILD_PLUGIN=OFF"
> +  ];

Ideally ideally we would put this behind a flag and only build without plugin when building for obv-vkcapture32 but nobody uses i686-linux to play VK games, much less capture them.
