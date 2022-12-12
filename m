From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 12 Dec 2022 09:46:05 +0000
Message-ID: <201917.rc1045601113@nixpkgs.nixlore.dev>
In-Reply-To: <201917.patch.729486a6670f@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.patch.729486a6670f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1045601113
X-GitHub-Login: SuperSandro2000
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

```suggestion
      PATH=${with pkgs; lib.makeBinPath [ common-updater-scripts jq ]}
```
We shouldn't leak the users PATH into the update script
