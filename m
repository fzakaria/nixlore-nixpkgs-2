From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbl: init at 0.3.1
Date: Tue, 26 Apr 2022 08:24:18 +0000
Message-ID: <155001.rc858429595@nixpkgs.nixlore.dev>
In-Reply-To: <155001.patch.48bf204a5893@nixpkgs.nixlore.dev>
References: <155001@nixpkgs.nixlore.dev> <155001.patch.48bf204a5893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155001#discussion_r858429595
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gbl/default.nix b/pkgs/tools/archivers/gbl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  cargoSha256 = "sha256-RUZ6wswRtV8chq3+bY9LTRf6IYMbZ9/GPl2X5UcF7d8=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  passthru.tests.version =
> +    testVersion { package = gbl; };

`testVersion` is an alias of `testers.testVersion` now (#169449), updating in #170385.

Btw the darwin build fails (https://hydra.nixos.org/build/174737028), maybe the Security framework is needed (or we just disable the darwin build).
