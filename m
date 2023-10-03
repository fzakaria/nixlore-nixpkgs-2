From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Tue, 03 Oct 2023 13:02:41 +0000
Message-ID: <212930.rc1344068987@nixpkgs.nixlore.dev>
In-Reply-To: <212930.rc1344031896@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.rc1344031896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1344068987
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, backend ? "transmission"
> +, recursiveHash ? true
> +, postFetch ? ""
> +, postUnpack ? ""
> +}:
> +let
> +  afterSuccess = writeScript "kill.sh" ''
> +    ${postUnpack}

@roberth In case people want to run something before and after the torrent is complete, i.e postUnpack, as all the other fetchers have.
