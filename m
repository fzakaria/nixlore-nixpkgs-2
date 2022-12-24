From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: unbreak on x86_64-darwin
Date: Sat, 24 Dec 2022 18:29:13 +0000
Message-ID: <207298.rc1056861823@nixpkgs.nixlore.dev>
In-Reply-To: <207298.patch.f5a98fef5ff4@nixpkgs.nixlore.dev>
References: <207298@nixpkgs.nixlore.dev> <207298.patch.f5a98fef5ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207298#discussion_r1056861823
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
> @@ -46,6 +47,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux ++ platforms.darwin;
>      license = licenses.gpl3Plus;
>      # never built on x86_64-darwin since first introduction in nixpkgs
> -    broken = stdenv.isDarwin && stdenv.isx86_64;
> +    # broken = stdenv.isDarwin && stdenv.isx86_64;

Just remove the line
