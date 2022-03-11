From: "0xbe7a" <0xbe7a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mopidy-ytmusic: 0.3.2 -> 0.3.5
Date: Fri, 11 Mar 2022 11:14:51 +0000
Message-ID: <155508.rc824619079@nixpkgs.nixlore.dev>
In-Reply-To: <155508.rc808619872@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev> <155508.rc808619872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508#discussion_r824619079
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
> @@ -16,7 +16,12 @@ python3Packages.buildPythonApplication rec {
> [...]
> 
> -  doCheck = false;
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'ytmusicapi>=0.19.1,<0.20.0' 'ytmusicapi>=0.19.1'
> +  '';
> +
> +  doCheck = true;

Yes, we could, but I do not use the package myself, nor do I maintain it or plan to
