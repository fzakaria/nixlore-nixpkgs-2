From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 11 Oct 2023 09:49:08 +0000
Message-ID: <257473.rc1354592258@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1347796686@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1347796686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1354592258
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/default.nix b/pkgs/development/interpreters/babashka/default.nix
> @@ -6,94 +6,109 @@
> [...]
> +      "--native-image-info"
> +      "--enable-preview"
>      ];
> +
> +    doInstallCheck = true;
> +
> +    installCheckPhase = ''
> +      $out/bin/bb --version | grep '${version}'

Addendum: The version check is also hardened in another way, namely that the dots aren't interpreted as "any character" anymore which would also have caused ambiguity (that's what the `F` flag is for).
