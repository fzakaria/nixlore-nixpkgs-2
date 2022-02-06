From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 16:20:15 +0000
Message-ID: <131891.rc800201925@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800111351@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800111351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800201925
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      (lib.mapAttrsToList
> +        (name: value: "    <key>${name}</key><string>${value}</string>")
> +        plist
> +      )
> +    ++ [
> +      "  </dict>"
> +      "</plist>"
> +    ];

Ah nice!  This works really well.  I'm now using this.
