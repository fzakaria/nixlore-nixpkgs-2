From: "VolodiaPG" <VolodiaPG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Tue, 18 Oct 2022 08:02:23 +0000
Message-ID: <168121.rc997859762@nixpkgs.nixlore.dev>
In-Reply-To: <168121.rc997598576@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.rc997598576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r997859762
X-GitHub-Login: VolodiaPG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  makeWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gcc-unwrapped.lib gtk3 udev ]}"
> +    "--prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}"
> +  ];
> +
> +  # Extract and copy executable in $out/bin
> +  installPhase = ''
> +    mkdir -p $out/share/applications $out/bin $out/opt/bin $out/share/icons/hicolor/scalable/apps/

It was supposed to be populated by a `.desktop` entry and its icon, however it looks like it got lost somewhere ; from what I've understood it wasn't being created using the correct method…
