From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: Add update script
Date: Sat, 01 Oct 2022 13:54:27 +0000
Message-ID: <180080.rc985102434@nixpkgs.nixlore.dev>
In-Reply-To: <180080.rc948659471@nixpkgs.nixlore.dev>
References: <180080@nixpkgs.nixlore.dev> <180080.rc948659471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180080#discussion_r985102434
X-GitHub-Login: AndersonTorres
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

The way you described it is a bit strange.

This derivation looks like two-in-one, because the `src` depends on the architecture. This way, this expr needs two updates.
Unfortunately I don't understand so well these updater scripts. 

Nonetheless I will throw an idea: treat all of them as one source, as if you need to download two files to build one final software.
