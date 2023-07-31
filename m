From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Mon, 31 Jul 2023 18:39:30 +0000
Message-ID: <238392.rc1279729872@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1271474385@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1271474385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1279729872
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37493,6 +37493,45 @@ with pkgs;
> [...]
> +    rev = "ee125707e2185d8bf3f35f8da67fafa893769c4f";
> +    sha256 = "sha256-w4Gg5kTB6yUj+BZxDMLMEksMBAdjQlywHuFAROdTZBo=";
> +  };
> +  xash3d-gearbox = callPackage ../games/xash3d/wrapper.nix {
> +    hlsdk = hlsdk-gearbox;
> +    name = "gearbox";
> +    dllname = "opfor";
> +  };

Well this was exactly the thing for which I was asking for help :p I had no clue how to do it. But finally I stumbled upon quake2 which showed me a good way. I now have a file `games.nix` where they are all defined, and with a function to avoid duplication, just the way I wanted to do it. In the future I will easily be able to add new games, which is good because there are many others which I didn't package yet. I am first trying to get this stuff merged, and besides I haven't tested any of the other games and am not interested in doing so right now.
