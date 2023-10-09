From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: Change updateScript
Date: Mon, 09 Oct 2023 18:36:35 +0000
Message-ID: <260017.rc1350678484@nixpkgs.nixlore.dev>
In-Reply-To: <260017.rc1350658871@nixpkgs.nixlore.dev>
References: <260017@nixpkgs.nixlore.dev> <260017.rc1350658871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260017#discussion_r1350678484
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -104,9 +103,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    passthru = {
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -    };
> +    updateScript = ./update.sh;

We just bumped from a pre-release to a full release (#259128), after bumping from pre-release to pre-release for awhile. I'm not sure this "year-and-a-half of big pre-releases" situation will never repeat now that it has happened once already, and I'd rather not disregard all updates for several months if it does.
