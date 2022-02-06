From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 00:49:03 +0000
Message-ID: <131891.rc800111351@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r873979814@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r873979814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800111351
X-GitHub-Login: uri-canva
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

I found `lib.generators.toPlist` that does something very similar, have a look if you can reuse that.
