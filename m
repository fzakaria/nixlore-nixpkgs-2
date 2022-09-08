From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:08:11 +0000
Message-ID: <190129.rc965873506@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965504310@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965504310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965873506
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +    src = with pkgs; runCommand "install-dotnet" ({
> +      outputHashAlgo = "sha256";
> +      outputHash = "sha256-IPQq9MyYrKhJaF85+EBVgT9+N9K1cnhBYPiEcxBbGDk=";
> +      outputHashMode = "recursive";
> +      nativeBuildInputs = [ curl cacert ];
> +    }) ''
> +    bash <(curl -sSL https://dot.net/v1/dotnet-install.sh) \
> +      --version 6.0.107 --install-dir $out

Sort of answered above, but basically this is the supported bootstrap sdk for 6.0.108.  I've since verified that 6.0.108 can be built using the output of itself as bootstrap, so we may want to use a 2-stage build.  Locally I've split the bootstrap sdk, and done this:

```nix
  sdk = callPackage ./sdk {
    bootstrap-sdk = callPackage ./sdk {
      bootstrap-sdk = callPackage ./sdk/bootstrap.nix {};
    };
  };
```
