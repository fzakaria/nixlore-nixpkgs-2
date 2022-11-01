From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 01 Nov 2022 11:27:45 +0000
Message-ID: <195473.rc1010330868@nixpkgs.nixlore.dev>
In-Reply-To: <195473@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1010330868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31899,7 +31899,10 @@ with pkgs;
>  
>    spotify-unwrapped = callPackage ../applications/audio/spotify { };
>  
> -  spotify = callPackage ../applications/audio/spotify/wrapper.nix { };
> +  spotify = if stdenv.isDarwin then
> +    spotify-unwrapped

This should be done one level higher.
