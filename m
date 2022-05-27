From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-black,openmoji-color: fix hanging builds
Date: Fri, 27 May 2022 23:21:21 +0000
Message-ID: <174795.rc884027534@nixpkgs.nixlore.dev>
In-Reply-To: <174795.rc883770283@nixpkgs.nixlore.dev>
References: <174795@nixpkgs.nixlore.dev> <174795.rc883770283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174795#discussion_r884027534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -14,6 +17,34 @@ let
>      [ "OpenMoji-Color.ttf" "OpenMoji-Black.ttf" ]
>      variant;
>  
> +  # With newer fontforge the build hangs, see
> +  # https://github.com/NixOS/nixpkgs/issues/167869
> +  # Patches etc taken from
> +  # https://github.com/NixOS/nixpkgs/commit/69da642a5a9bb433138ba1b13c8d56fb5bb6ec05
> +  fontforge-20201107 = fontforge.overrideAttrs (old: rec {

🤔 could be. I am not sure right now.

Then normally something like the following is used

```suggestion
  fontforge' = fontforge.overrideAttrs (old: rec {
```
