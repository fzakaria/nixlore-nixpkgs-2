From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 03 Apr 2021 00:39:15 +0000
Message-ID: <112477.rc606537783@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606371103@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606371103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606537783
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -79,6 +217,71 @@ mkShell {
> [...]
> +    nodePackages.node2nix
> +    # formatting js file
> +    nodePackages.prettier
> +  ];
> +
> +  inputs = basePackages ++ lib.optional stdenv.isLinux inotify-tools
> +    ++ lib.optionals stdenv.isDarwin
> +    (with darwin.apple_sdk.frameworks; [ CoreFoundation CoreServices ]);

I agree with you in the case of a nixpkgs package. However this file is just meant to be shell.nix example.
Do you still feel that we should recommend something different?
