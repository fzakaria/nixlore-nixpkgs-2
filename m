From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: patch an upstream bug in --strip-debug
Date: Fri, 14 Jul 2023 14:40:05 +0000
Message-ID: <243384.rc1263816150@nixpkgs.nixlore.dev>
In-Reply-To: <243384.rc1263810781@nixpkgs.nixlore.dev>
References: <243384@nixpkgs.nixlore.dev> <243384.rc1263810781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243384#discussion_r1263816150
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
>      mimalloc
>    ];
>  
> +  patches = [
> +    ./fix-debug-strip.patch # fix --debug-strip; https://github.com/rui314/mold/pull/1038

Just to be clear, we can and should migrate this to `fetchpatch` if I'm wrong, or at least once the patch is merged into main, and delete the local file. At worst case I guess if we did it now, all that could happen is the build breaking, though that would be a shame.
