From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Mon, 04 Dec 2023 01:16:19 +0000
Message-ID: <244426.rc1413278592@nixpkgs.nixlore.dev>
In-Reply-To: <244426.rc1413200930@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.rc1413200930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1413278592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -49,20 +52,27 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Improved version of the X-Ray Engine, the game engine used in the world-famous S.T.A.L.K.E.R. game series by GSC Game World";
>      homepage = "https://github.com/OpenXRay/xray-16/";
>      license = licenses.unfree // {
>        url = "https://github.com/OpenXRay/xray-16/blob/${version}/License.txt";
>      };
>      maintainers = with maintainers; [ OPNA2608 ];
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

Because for our usage x86_64 and aarch64 is basically linux because the other platforms are all so low in tier that they don't really mater. This field mostly used for hydra that it doesn't continuously build things that are known to not work. So micro managing this is not worth the effort especially if the list is already that long.
