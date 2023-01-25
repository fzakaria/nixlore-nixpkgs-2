From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riff: init at 1.0.3
Date: Wed, 25 Jan 2023 00:37:48 +0000
Message-ID: <210266.rc1086090959@nixpkgs.nixlore.dev>
In-Reply-To: <210266.patch.50ebb3bad826@nixpkgs.nixlore.dev>
References: <210266@nixpkgs.nixlore.dev> <210266.patch.50ebb3bad826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210266#discussion_r1086090959
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/riff/default.nix b/pkgs/development/tools/misc/riff/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/riff --set-default RIFF_DISABLE_TELEMETRY true

@alyssais I disabled telemetry by default
