From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 11 Oct 2023 09:43:17 +0000
Message-ID: <257473.rc1354585107@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1347796686@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1347796686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1354585107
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

Wow, thanks a lot for that deep dive! :bow: I took the liberty to file [an issue for `deps.clj` linking to your write up](https://github.com/borkdude/deps.clj/issues/114) and added your workaround with a comment pointing to the ticket to the code.

While in there, I also hardened the version test by quoting the expected version and passing the `w` and `F` flags to `grep` so that we match the version exactly. Without that,  "1.11.1.1413" would also have satisfied versions which happen to be substrings of that version, e.g. "1.11.1.14". 

I think with that we're finally good to merge (provided the tests pass this time ...)
