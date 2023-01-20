From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Fri, 20 Jan 2023 14:34:17 +0000
Message-ID: <204005.rc1082621057@nixpkgs.nixlore.dev>
In-Reply-To: <204005.rc1082488423@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev> <204005.rc1082488423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#discussion_r1082621057
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -1,45 +1,120 @@
> [...]
> +
> +  unpackCmd = ''
> +    runHook preUnpack
> +
> +    dpkg-deb -x $src src
> +
> +    runHook postUnpack
> +  '';

What's the proper way to do this? Searching GitHub for "repo:NixOS/nixpkgs unpackCmd dpkg" reveals a bunch of ways to do this. Originally I was considering switching to `unpackPhase` with `dpkg-deb -x $src .`
