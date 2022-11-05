From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Sat, 05 Nov 2022 22:48:21 +0000
Message-ID: <195473.rc1014735321@nixpkgs.nixlore.dev>
In-Reply-To: <195473.rc1010330868@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.rc1010330868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1014735321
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

I mean one level lower.

It is a bit awkward to get a wrapped package on Linux and an unwrapped on darwin from the same attribute. One a second look we could remove that wrapper entirely and move the one functionality into the spotify package itself then we also don't need to make this awkward condition here.
