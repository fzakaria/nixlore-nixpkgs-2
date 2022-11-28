From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.sponsorblock: replace update script with nix-update
Date: Mon, 28 Nov 2022 01:10:30 +0000
Message-ID: <203371.rc1033048398@nixpkgs.nixlore.dev>
In-Reply-To: <203371.patch.fe0257891bbc@nixpkgs.nixlore.dev>
References: <203371@nixpkgs.nixlore.dev> <203371.patch.fe0257891bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203371#discussion_r1033048398
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation {
>  
>    passthru = {
>      scriptName = "sponsorblock.lua";
> -    updateScript = ./update-sponsorblock.sh;
> +    updateScript = nix-update-script { attrPath = "mpvScripts.sponsorblock"; extraArgs = [ "--version=branch" ]; };

```suggestion
    updateScript = nix-update-script {
      attrPath = "mpvScripts.sponsorblock";
      extraArgs = [ "--version=branch" ];
    };
```
