From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Fri, 24 Jul 2020 07:59:03 +0000
Message-ID: <93711.rc459905741@nixpkgs.nixlore.dev>
In-Reply-To: <93711.patch.ba89f01861d2@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev> <93711.patch.ba89f01861d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#discussion_r459905741
X-GitHub-Login: flokli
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

Getting this from another package is dirty, and considering the version this patch is pointing to breaks darwin (see https://github.com/go-piv/piv-go/pull/75), and `piv-go` might not be needed at all, let's reach out to upstream on their `go.sum` file.
