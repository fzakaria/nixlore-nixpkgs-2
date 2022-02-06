From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 16:27:36 +0000
Message-ID: <131891.rc800202824@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800111830@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800111830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800202824
X-GitHub-Login: hexagonal-sun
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

Unlike `.desktop` files, the icon file needs to live inside the DAL.  If the DAL was a seperate derivation, we'd end up with a dependency cycle:

* DAL -> package (referencing the executable)
* package -> DAL (referencing the icon)
