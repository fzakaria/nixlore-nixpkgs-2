From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 21:07:12 +0000
Message-ID: <131891.rc800100005@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800057185@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800057185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800100005
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/generate-darwin-launcher.sh b/pkgs/build-support/setup-hooks/generate-darwin-launcher.sh
> @@ -0,0 +1,90 @@
> [...]
> +    mkdir -p "$out/Applications/${name}.app/Contents/MacOS"
> +    mkdir -p "$out/Applications/${name}.app/Contents/Resources"
> +
> +    if [ -n "$iconFile" ]; then
> +        png2icns "$out/Applications/${name}.app/Contents/Resources/icon.icns" "$iconFile";
> +    fi
> +
> +    cat > "$out/Applications/${name}.app/Contents/Info.plist" <<EOF

Maybe that's a suitable place. Though make-darwin-application isn't a setup hook and sourcing setup.sh from there seems a bit weird.
