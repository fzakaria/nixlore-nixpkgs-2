From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-fiddle: init 0.31.0
Date: Mon, 26 Dec 2022 21:36:31 +0000
Message-ID: <207505.rc1057348797@nixpkgs.nixlore.dev>
In-Reply-To: <207505.rc1057346465@nixpkgs.nixlore.dev>
References: <207505@nixpkgs.nixlore.dev> <207505.rc1057346465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207505#discussion_r1057348797
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron-fiddle/default.nix b/pkgs/development/tools/electron-fiddle/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +buildFHSUserEnv {
> +  name = "electron-fiddle";
> +  runScript = "${electron}/bin/electron ${unwrapped}/lib/electron-fiddle/resources/app.asar";
> +  extraInstallCommands = ''
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    ln -s "${unwrapped}/share/icons/hicolor/scalable/apps/electron-fiddle.svg" "$out/share/icons/hicolor/scalable/apps/"
> +    mkdir -p "$out/share/applications"
> +    cat <<EOF > "$out/share/applications/electron-fiddle.desktop"

Done (`makeDesktopItem`).
