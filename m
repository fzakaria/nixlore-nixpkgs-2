From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: 0.15.9 -> 1.0.0
Date: Fri, 14 Oct 2022 08:36:35 +0000
Message-ID: <195853.rc995501494@nixpkgs.nixlore.dev>
In-Reply-To: <195853.rc995157350@nixpkgs.nixlore.dev>
References: <195853@nixpkgs.nixlore.dev> <195853.rc995157350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195853#discussion_r995501494
X-GitHub-Login: bobby285271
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

> but used different hashes

@arathunku They are same hash but different representation, you can check https://nixos.wiki/wiki/Nix_Hash. *In most case* any representation is okay in nixpkgs.

```
$ nix hash to-base32 sha256-KVWqdXzbQT93Dj4yesdnfFwAdYin1vfpPsj/ur1AGA0=
038q82yvmzy87vlzgmm7i1sh0p3wcz3plciy1rvkyhfvgisslm99
```
