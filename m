From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: Fix some qt issues
Date: Mon, 29 Nov 2021 11:36:05 +0000
Message-ID: <147464.rc758278126@nixpkgs.nixlore.dev>
In-Reply-To: <147464.rc758223562@nixpkgs.nixlore.dev>
References: <147464@nixpkgs.nixlore.dev> <147464.rc758223562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147464#discussion_r758278126
X-GitHub-Login: turion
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

Ok. Maybe this should be documented somehow? In the description maybe? Or else open an issue that tracks this problem, and link it here? Otherwise everything is looking great for me.
