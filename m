From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: Add update script
Date: Thu, 06 Oct 2022 10:02:25 +0000
Message-ID: <180080.rc988840851@nixpkgs.nixlore.dev>
In-Reply-To: <180080.rc948659471@nixpkgs.nixlore.dev>
References: <180080@nixpkgs.nixlore.dev> <180080.rc948659471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180080#discussion_r988840851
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

I went through a few other packages and it seems to be an unsolved issue in general :(
It looks like libreoffice has the best non-hacky solution which essentially does something like mine: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/darwin/default.nix#L70

I'll do the same and see if I can make something more generic/reusable in the future.
