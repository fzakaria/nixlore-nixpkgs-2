From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: Add update script
Date: Fri, 07 Oct 2022 10:17:46 +0000
Message-ID: <180080.rc989931639@nixpkgs.nixlore.dev>
In-Reply-To: <180080.rc989598034@nixpkgs.nixlore.dev>
References: <180080@nixpkgs.nixlore.dev> <180080.rc989598034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180080#discussion_r989931639
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/updater.sh b/pkgs/applications/audio/reaper/updater.sh
> @@ -0,0 +1,18 @@
> [...]
> +reaper_ver=$(curl -Ls https://www.reaper.fm/download.php | grep -o 'Version [0-9]\.[0-9]*' | head -n1 | cut -d' ' -f2)
> +
> +function set_hash_for_arch() {
> +  local arch=$1
> +  pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_linux_$arch.tar.xz)
> +  pkg_hash=$(nix hash to-sri "sha256:$pkg_hash")
> +  # reset the version so the second architecture update doesn't get ignored
> +  update-source-version reaper 0 "sha256:0000000000000000000000000000000000000000000000000000000000000000" --system=$arch-linux

Changed to sha256- :scream: :scream: :scream: :scream:
