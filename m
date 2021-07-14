From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.postcss-cli: add passthru.tests
Date: Wed, 14 Jul 2021 18:13:55 +0000
Message-ID: <130204.rc669845012@nixpkgs.nixlore.dev>
In-Reply-To: <130204.rc669794983@nixpkgs.nixlore.dev>
References: <130204@nixpkgs.nixlore.dev> <130204.rc669794983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130204#discussion_r669845012
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/package-tests/postcss-cli.nix b/pkgs/development/node-packages/package-tests/postcss-cli.nix
> @@ -0,0 +1,21 @@
> [...]
> +    if [[ "$claimed_version" != "${version}" ]]; then
> +      echo "Error: program version does not match package version ($claimed_version != ${version})"
> +      exit 1
> +    fi
> +
> +    # run basic help command
> +    ${postcss-cli}/bin/postcss --help > /dev/null
> +

AFAICT, postcss-cli has no built-in functionality to process CSS, everything seems to be done via plugins. I was planning to add autoprefixer in a different PR. If you like, I can make that PR and when it is accepted, change this PR to test postcss-cli with autoprefixer.
