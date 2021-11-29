From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: Fix some qt issues
Date: Mon, 29 Nov 2021 11:26:29 +0000
Message-ID: <147464.rc758271408@nixpkgs.nixlore.dev>
In-Reply-To: <147464.rc758223562@nixpkgs.nixlore.dev>
References: <147464@nixpkgs.nixlore.dev> <147464.rc758223562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147464#discussion_r758271408
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -29,9 +29,8 @@ mkDerivation rec {
>    qtWrapperArgs = [
>      # MuseScore JACK backend loads libjack at runtime.
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}"
> -    # Work around crash on update from 3.4.2 to 3.5.0
> -    # https://bugreports.qt.io/browse/QTBUG-85967
> -    "--set QML_DISABLE_DISK_CACHE 1"
> +    # There are some issues with using the wayland backend
> +    "--set QT_QPA_PLATFORM xcb"

> So it's not possible to use it with Wayland?

It seems so.. Try to launch `musescore` that's from `master` with `QT_QPA_PLATFORM=wayland` and open a music sheet. Notice how the GUI is mostly unresponsive.
