From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 13:25:22 +0000
Message-ID: <182196.rc925604372@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925537114@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925537114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925604372
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    mkdir -p $out/bin $out/lib $out/share/icons/hicolor/scalable/apps
> +    cp -r artifacts/linux-x64/** $out/lib
> +    cp -r $desktopItem/share/applications $out/share
> +    ln -s $out/lib/Images/ILSpy.png $out/share/icons/hicolor/scalable/apps/${pname}.png
> +
> +    chmod +x $out/lib/${pname}
> +    wrapProgram $out/lib/${pname} --prefix LD_LIBRARY_PATH : ${libraryPath}
> +    mv $out/lib/${pname} $out/bin

Because pname should be overridable without messing up other parts of the derivation, e.g. if you add debug info you might add a -debug postfix to distinguish the package from the original.
