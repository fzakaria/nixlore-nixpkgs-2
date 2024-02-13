From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] softether: update (including multiple security fix), multple module bug fixes, optional regional-lockout removing patch
Date: Tue, 13 Feb 2024 10:06:05 +0000
Message-ID: <248287.rc1487531067@nixpkgs.nixlore.dev>
In-Reply-To: <248287.patch.f4fb7309a4b4@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev> <248287.patch.f4fb7309a4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287#discussion_r1487531067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.softether.org/";
>      license = licenses.asl20;
>      maintainers = [ maintainers.rick68 ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = intersectLists (platforms.linux ++ platforms.freebsd ++ platforms.darwin ++ platforms.openbsd) (platforms.x86 ++ platforms.arm ++ platforms.aarch64 ++ platforms.mips ++ platforms.power);

This is way more complicated than we should be. Just using unix is good enough for hydra and makes this way easier to reason about.
