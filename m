From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimserver: add perlPackages.NetHTTPSNB as a dependency
Date: Wed, 13 Jan 2021 19:53:13 +0000
Message-ID: <109299.rc556789594@nixpkgs.nixlore.dev>
In-Reply-To: <109299.patch.b8bd0dbfc318@nixpkgs.nixlore.dev>
References: <109299@nixpkgs.nixlore.dev> <109299.patch.b8bd0dbfc318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109299#discussion_r556789594
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15106,6 +15106,28 @@ let
> [...]
> +      sha256 = "0kwc4z8pqnbc396wjnlgdmri10zdh91f2bi6saxkpfjzlm7wysba";
> +    };
> +    propagatedBuildInputs = [ URI ];
> +    __darwinAllowLocalNetworking = true;
> +
> +    # requires network
> +    doCheck = false;
> +

After including IOSocketSSL, tests pass on Linux. The tests are against a listening socket on localhost.

I don't have a Darwin machine at hand, but I don't think `__darwinAllowLocalNetworking` is required for this sort of test.

```suggestion
```
