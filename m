From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: Add update script
Date: Thu, 18 Aug 2022 05:21:26 +0000
Message-ID: <180080.rc948659471@nixpkgs.nixlore.dev>
In-Reply-To: <180080.patch.f38a04a4ab5b@nixpkgs.nixlore.dev>
References: <180080@nixpkgs.nixlore.dev> <180080.patch.f38a04a4ab5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180080#discussion_r948659471
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/updater.sh b/pkgs/applications/audio/reaper/updater.sh
> @@ -0,0 +1,17 @@
> [...]
> +
> +set -euo pipefail
> +
> +reaper_ver=$(curl -Ls https://www.reaper.fm/download.php | grep -o 'Version [0-9]\.[0-9]*' | head -n1 | cut -d' ' -f2)
> +
> +function set_hash_for_arch() {
> +  local arch=$1
> +  local suffix=$2

I can't think of a better way to do this. The first update run updates both the hash and the version, then the second run fails because the version is already updated. But we need both to update different architectures...
If there's a less hacky way to do it, I'm interested to hear.
