From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Mon, 17 Oct 2022 23:52:39 +0000
Message-ID: <168121.rc997598576@nixpkgs.nixlore.dev>
In-Reply-To: <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r997598576
X-GitHub-Login: gdamjan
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

`$out/share/applications` and `$out/opt/bin` seem to be empty, is there expected to be something there?
