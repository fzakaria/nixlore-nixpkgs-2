From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 12 Dec 2022 20:31:52 +0000
Message-ID: <201917.rc1046361774@nixpkgs.nixlore.dev>
In-Reply-To: <201917.rc1045656562@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.rc1045656562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1046361774
X-GitHub-Login: rhendric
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

Wouldn't that import sources.nix into the store and reference that copy?
