From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sat, 24 Sep 2022 16:56:56 +0000
Message-ID: <192787.rc979274422@nixpkgs.nixlore.dev>
In-Reply-To: <192787.rc979272658@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.rc979272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979274422
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
> @@ -0,0 +1,19 @@
> +{ runCommand, fetchurl, lib }:
> +runCommand "glasstty-ttf" {
> +  src = fetchurl {
> +    meta = with lib; {

I just mean that runCommand allows you to

1. Build stuff
2. Reference nix store paths

Whereas fetchurl + postfetch limits you to data, which can be easily modified by accident in postFetch, instead of being an immutable source. This font is practically just data, but I don't see why it should be artificially limited. It's just a matter of preference IMO.
