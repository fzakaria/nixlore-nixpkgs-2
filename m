From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 00:36:07 +0000
Message-ID: <152273.rc842240665@nixpkgs.nixlore.dev>
In-Reply-To: <152273.patch.747d2ec39cbe@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.patch.747d2ec39cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r842240665
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -166,16 +176,31 @@ stdenv.mkDerivation rec {
> [...]
> +  # - put it in the right place, it shouldn't be in "$out/audacity"
> +  # - Add the ffmpeg dynamic dependency
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    rm "$out/audacity"
> +    wrapProgram "$out/bin/audacity" \
> +      --prefix LD_LIBRARY_PATH : "$out/lib/audacity":${lib.makeLibraryPath [ ffmpeg_4 ]} \
> +      --suffix AUDACITY_MODULES_PATH : "$out/lib/audacity/modules" \
> +      --suffix AUDACITY_PATH : "$out/share/audacity"

I fixed the issues with this, the package is working well now. I also rebased this PR on top of master to fix the conflict
