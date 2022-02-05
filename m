From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 16:42:50 +0000
Message-ID: <131891.rc800075446@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800049385@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800049385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800075446
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    EOF
> +    cat > "$out/Applications/${name}.app/Contents/MacOS/${name}" <<EOF
> +    #!/bin/bash
> +    exec ${exec}
> +    EOF
> +    chmod +x "$out/Applications/${name}.app/Contents/MacOS/${name}"
> +  '' + lib.optionalString (icon != null) ''
> +    ln -s ${icon} $out/Applications/${name}.app/Contents/Resources/${name}.icns

Agreed, although I think MacOS needs it's icons to be converted to the `.icns` format for them to be displayed.
