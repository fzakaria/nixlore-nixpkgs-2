From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 02 Apr 2021 18:49:06 +0000
Message-ID: <112477.rc606371103@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606371103
X-GitHub-Login: SuperSandro2000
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

That line wouldn't be valid in a nixpkgs package and ``CoreFoundation CoreServices`` would need to be inputs.
