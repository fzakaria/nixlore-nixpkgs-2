From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hledger-check-fancyassertions: init at 1.23
Date: Thu, 30 Sep 2021 09:14:47 +0000
Message-ID: <139534.rc719216128@nixpkgs.nixlore.dev>
In-Reply-To: <139534.patch.0ec6fc72a0cc@nixpkgs.nixlore.dev>
References: <139534@nixpkgs.nixlore.dev> <139534.patch.0ec6fc72a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139534#discussion_r719216128
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/hledger-check-fancyassertions/default.nix b/pkgs/applications/office/hledger-check-fancyassertions/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      ];
> +      inherit ghc;
> +    }
> +    src;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D ${executable} $out/bin/${pname}

Makes sure changing `executable` using `overrideAttrs` works correctly.

```suggestion
    install -D $executable $out/bin/${pname}
```
