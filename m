From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Fri, 06 Oct 2023 10:22:21 +0000
Message-ID: <257473.rc1348532106@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1347796686@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1347796686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1348532106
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

Hmm why would that only happen on Darwin? Feeling a bit reluctant to apply the fix without understanding that first... any clue?
