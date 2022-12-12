From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 12 Dec 2022 20:29:28 +0000
Message-ID: <201917.rc1046359824@nixpkgs.nixlore.dev>
In-Reply-To: <201917.rc1045656562@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.rc1045656562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1046359824
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -12,6 +12,15 @@ let fetchurl = args@{url, sha256, ...}:
>    pkgs.fetchFromGitHub { inherit owner repo rev sha256; } // args;
>      fetchFromGitLab = args@{domain, owner, repo, rev, sha256, ...}:
>    pkgs.fetchFromGitLab { inherit domain owner repo rev sha256; } // args;
> +
> +    updateScriptPreamble = ''
> +      set -eou pipefail
> +      PATH=${with pkgs; lib.makeBinPath [ common-updater-scripts jq ]}:$PATH
> +      sources_file=${__curPos.file}

`${./sources.nix}` would be an eval-time construct, but not sure if it is any better…
