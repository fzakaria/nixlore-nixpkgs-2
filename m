From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: 3.1.1 -> 4.1.0; add meta.mainProgram and other fixes
Date: Wed, 16 Aug 2023 06:17:36 +0000
Message-ID: <249245.rc1295424943@nixpkgs.nixlore.dev>
In-Reply-To: <249245.patch.0a5c7c46a8be@nixpkgs.nixlore.dev>
References: <249245@nixpkgs.nixlore.dev> <249245.patch.0a5c7c46a8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249245#discussion_r1295424943
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
> @@ -38,7 +73,9 @@ stdenv.mkDerivation rec {
>        MusE aims to be a complete multitrack virtual studio for Linux,
>        it is published under the GNU General Public License.
>      '';
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ orivej ];
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ eclairevoyant orivej ];
> +    platforms = [ "x86_64-linux" ];

I see mentions of RPi in the issues, maybe `lib.platforms.linux`-would be a better fit? CI will test-build on `aarch64-linux` for you, and I can verify on my ARM hardware.
