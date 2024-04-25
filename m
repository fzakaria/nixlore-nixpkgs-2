From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: init at 8.3.42
Date: Thu, 25 Apr 2024 22:16:18 +0000
Message-ID: <248403.rc1580190448@nixpkgs.nixlore.dev>
In-Reply-To: <248403.rc1578545682@nixpkgs.nixlore.dev>
References: <248403@nixpkgs.nixlore.dev> <248403.rc1578545682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248403#discussion_r1580190448
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications
> +    cp -r ${extracted}/usr/share/icons $out/share/
> +    cp ${extracted}/fflogs.desktop $out/share/applications/
> +    sed -i s@^Exec=.\*@Exec=$out/bin/fflogs@g $out/share/applications/fflogs.desktop

some desktop environments like gnome will copy dekstop entries to `~/.config/autostart` to schedule them for automatic start on login. Store paths may go out of date and get garbage collected, causing the startup entries to stop working.
