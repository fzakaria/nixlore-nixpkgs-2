From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:11:25 +0000
Message-ID: <227333.rc1195069461@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.fb9fef4b11c6@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.fb9fef4b11c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195069461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-test-utils/default.nix b/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # and disable their tests. This prevents the cycle at the cost of building
> +  # these packages twice, once with tests and once without. The duplication
> +  # only exists at build-time, however, and is not present in the runtime
> +  # closure of packages that use this.
> +  opentelemetry-api = noPythonCheck (callPackage ../opentelemetry-api { });
> +  opentelemetry-sdk = noPythonCheck (callPackage ../opentelemetry-sdk {
> +    inherit opentelemetry-api;
> +  });

This is not allowed in pythonPackages. Please disable the tests by default and run them in passthru like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix#L54
