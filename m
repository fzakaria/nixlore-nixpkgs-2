From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sat, 24 Sep 2022 16:52:05 +0000
Message-ID: <192787.rc979273688@nixpkgs.nixlore.dev>
In-Reply-To: <192787.rc979272658@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.rc979272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979273688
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

Derp. I was writing this with him and I missed that too. As for the postFetch suggestion, it's harder to guarantee the sha256 as it's possible to accidentally mutate the data, I don't like that possibility. The ttf can be compiled from source too, in the future, should we want to. I like the runCommand pattern better personally.
