From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:11:22 +0000
Message-ID: <126990.rc727380187@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727380187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -48,62 +50,111 @@ stdenv.mkDerivation {
> [...]
> +    mkdir -p license
> +    cp ${ipp-crypto-no_mitigation.src}/LICENSE ./license
> +  '' +
> +  # Build the SDK installation package.
> +  # Nix patches make so that $(SHELL) defaults to "sh" instead of "/bin/sh".
> +  # The build uses $(SHELL) as an argument to file -L which requires a path.
> +  ''
>      cd ../..

```suggestion

    # Build the SDK installation package.
    # Nix patches make so that $(SHELL) defaults to "sh" instead of "/bin/sh".
    # The build uses $(SHELL) as an argument to file -L which requires a path.
    cd ../..
```
