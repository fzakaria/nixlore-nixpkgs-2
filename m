From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sat, 05 Feb 2022 20:00:57 +0000
Message-ID: <131891.rc800094660@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800049385@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800049385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800094660
X-GitHub-Login: toonn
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

Yes, it does. But we generate the `.icns` anyway later so we could just copy that.
