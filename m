From: "arathunku" <arathunku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: 0.15.9 -> 1.0.0
Date: Fri, 14 Oct 2022 04:21:01 +0000
Message-ID: <195853.rc995327680@nixpkgs.nixlore.dev>
In-Reply-To: <195853.rc995157350@nixpkgs.nixlore.dev>
References: <195853@nixpkgs.nixlore.dev> <195853.rc995157350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195853#discussion_r995327680
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -25,7 +25,7 @@ let
>    filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
>    src = fetchurl {
>      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
> -    sha256 = if stdenv.isDarwin then "1q9almr8k1i2wzksd09libgnvypj5k9j15y6cxg4rgnw32fa152n" else "sha256-Qz1Ic5FtxXIk8J/2spNZaqpPIgx3yNyXiAQllbVrGjw=";
> +    sha256 = if stdenv.isDarwin then "1q9almr8k1i2wzksd09libgnvypj5k9j15y6cxg4rgnw32fa152n" else "sha256-H1Cl9SBz/mwN8gezFkcV4KxI7+xVjQV2AtyLKyjVpI8=";

Hello there, I was going to manually update Obsidian but used different hashes(?!) successfully. How is that possible? How did you obtain your hash? :smile: 
```sh
$ nix-prefetch-url https://github.com/obsidianmd/obsidian-releases/releases/download/v1.0.0/obsidian-1.0.0.tar.gz
path is '/nix/store/5y8yic1cw48d4w64p5xl6hp3qas2nf2r-obsidian-1.0.0.tar.gz'
13x4sll2p2yw09v0b3amxkplib702m3idcq7y86nrzkk43ssal0z
took 1m19s ~/code/nixpkgs on  obsidian-v1.0.0 [$]
$ nix-prefetch-url https://github.com/obsidianmd/obsidian-releases/releases/download/v1.0.0/Obsidian-1.0.0-universal.dmg
path is '/nix/store/98dvqrhhwsmpd8hp10dfw9mp8ks005cz-Obsidian-1.0.0-universal.dmg'
038q82yvmzy87vlzgmm7i1sh0p3wcz3plciy1rvkyhfvgisslm99
```
