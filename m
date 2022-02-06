From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 16:16:22 +0000
Message-ID: <131891.rc800201459@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800057076@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800057076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800201459
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/generate-darwin-launcher.sh b/pkgs/build-support/setup-hooks/generate-darwin-launcher.sh
> @@ -0,0 +1,90 @@
> [...]
> +    local -r iconName=$(getDesktopParam "${file}" "Icon")
> +    local -r iconFile=$(getIconFile "$iconName")
> +
> +    mkdir -p "$out/Applications/${name}.app/Contents/MacOS"
> +    mkdir -p "$out/Applications/${name}.app/Contents/Resources"
> +
> +    if [ -n "$iconFile" ]; then
> +        png2icns "$out/Applications/${name}.app/Contents/Resources/icon.icns" "$iconFile";

Aha!  Good point.  I've fixed that now.  Although the main compilation is that only *certain* sizses are allowed.  The script will now find all the appropriate icons and covert those.
