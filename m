From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Thu, 24 Feb 2022 23:07:05 +0000
Message-ID: <161725.rc814346451@nixpkgs.nixlore.dev>
In-Reply-To: <161725.rc814336646@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev> <161725.rc814336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#discussion_r814346451
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -24,10 +26,14 @@ buildPythonPackage rec {
> [...]
> +    # fails if IPv6 isn't available
> +    "test_resolver_override"
>    ];
>  
>    nativeBuildInputs = [
>      setuptools-scm
> +  ] ++ lib.optional stdenv.isDarwin [
> +    cacert

Yes, at least on my machine, I get failing tests saying, e.g.:
```
ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1129)
```

I just force pushed a changed that adds it to `checkInputs`, instead of a `nativeBuildInputs`.
