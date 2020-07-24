From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Fri, 24 Jul 2020 08:09:53 +0000
Message-ID: <93711.rc459910440@nixpkgs.nixlore.dev>
In-Reply-To: <93711.rc459905741@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev> <93711.rc459905741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#discussion_r459910440
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -1,19 +1,30 @@
> [...]
> +  buildInputs =
> +    lib.optional stdenv.isLinux (lib.getDev pcsclite)
> +    ++ lib.optional stdenv.isDarwin (darwin.apple_sdk.frameworks.PCSC);
> +
> +  # pull in go-piv/piv-go#75
> +  # once go-piv/piv-go#75 is merged and released, we should
> +  # use the released version (and push upstream to do the same)
> +  patches = [ ../yubikey-agent/use-piv-go-75.patch ];

`piv-go` _is_ needed. Package doesn't build without it.
