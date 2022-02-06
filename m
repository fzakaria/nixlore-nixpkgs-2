From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 00:56:20 +0000
Message-ID: <131891.rc800111830@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r873979814@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r873979814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800111830
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +        plist
> +      )
> +    ++ [
> +      "  </dict>"
> +      "</plist>"
> +    ];
> +in
> +  writeShellScript "make-darwin-application-${name}" (''

Why is this a shell script to run rather than a derivation? `makeDesktopItem` is a derivation, but it does require copying / linking the output into the output of the derivation that uses it, so maybe this is nicer.
