From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Sun, 06 Nov 2022 15:57:49 +0000
Message-ID: <195473.rc1014853836@nixpkgs.nixlore.dev>
In-Reply-To: <195473.rc1014839795@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.rc1014839795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1014853836
X-GitHub-Login: Enzime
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

The majority of apps I've seen in nixpkgs do it this way:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/postman/default.nix#L17-L19
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/default.nix#L23
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/p4v/default.nix#L22-L23
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/discord/default.nix#L60-L63
