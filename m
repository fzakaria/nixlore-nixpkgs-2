From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 13:21:49 +0000
Message-ID: <131891.rc800057185@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r873926567@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r873926567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800057185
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

Can we not reuse make-darwin-application? Granted, there's not much duplication but it seems inelegant anyway unless it's strictly necessary?
