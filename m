From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Thu, 01 Dec 2022 15:47:12 +0000
Message-ID: <203487.rc1037280241@nixpkgs.nixlore.dev>
In-Reply-To: <203487.rc1036998818@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev> <203487.rc1036998818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#discussion_r1037280241
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    x64-osx_hash = "sha256-zLwfAOXIjr3YCs7aVdC1spBhEkPld0ndBPueOTSgkN0=";
> +  }."${arch}-${os}_hash";
> +in stdenv.mkDerivation rec {
> +  pname = "readarr";
> +  version = "0.1.1.1320";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Readarr/Readarr/releases/download/v${version}/Readarr.develop.${version}.${os}-core-${arch}.tar.gz";

I'm unaware of the background to building these from the archives. I remember that Jellyfin was also built like this at one point too, and in a7ccfa062cc it was updated to build from source. The current machinery for jellyfin might be a good example to copy for all the `*arr` servers in future, though I haven't tried it myself. If you felt like trying it for `readarr`, I could help switch the others over too. (I'm personally fine with the current approach in this PR in practice, so not trying to block it.)
