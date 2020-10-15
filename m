From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Thu, 15 Oct 2020 15:38:23 +0000
Message-ID: <100450.rc505643828@nixpkgs.nixlore.dev>
In-Reply-To: <100450.rc505306604@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.rc505306604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r505643828
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -44,6 +47,7 @@ mkDerivation rec {
>      qtbase qtimageformats gtk3 libsForQt5.libdbusmenu enchant2 lz4 xxHash
>      dee ffmpeg openalSoft minizip libopus alsaLib libpulseaudio range-v3
>      tl-expected hunspell
> +    tg_owt tg_owt.src # Source is used for include directories.

@jtojnar
Third party libraries are in-tree and output `tg_owtTargets.cmake` reference these third party include directories, which default to be under  `/build/source`.
So I patched CMakeLists of tg_owt to build with store path `$src`, and it references absolute paths to `tg_owt.src` (store path). That's why it is needed here.

All cmake files of tg_owt are written for in-tree build and don't handle install and include directories for install at all.
This is just an easy but of course quite ugly way to make it work.
