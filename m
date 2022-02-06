From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 00:58:08 +0000
Message-ID: <131891.rc800112153@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r873979814@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r873979814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800112153
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    EOF
> +    chmod +x "$out/Applications/${name}.app/Contents/MacOS/${name}"
> +  '' + lib.optionalString (icon != null) ''
> +    ln -s ${icon} $out/Applications/${name}.app/Contents/Resources/${name}.icns
> +  '' + ''
> +    }
> +
> +    preDistPhases+=" makeDarwinApplicationPhase"

Adding phases is usually done in hooks, is that how this is meant to be used?
