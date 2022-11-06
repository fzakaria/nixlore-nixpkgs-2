From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Sun, 06 Nov 2022 14:32:09 +0000
Message-ID: <195473.rc1014839795@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1014839795
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -1,181 +1,18 @@
> [...]
> +    maintainers = with maintainers; [ eelco ftrvxmtrx sheenobu timokau ma27 ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
>    };
> -}
> +
> +in if stdenv.isDarwin
> +then callPackage ./darwin.nix { inherit pname meta; }
> +else callPackage ./linux.nix { inherit pname meta; }

Do this in all-packages.
