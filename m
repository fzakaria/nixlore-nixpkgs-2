From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Wed, 27 Oct 2021 19:33:06 +0000
Message-ID: <137707.rc737783676@nixpkgs.nixlore.dev>
In-Reply-To: <137707.rc737782781@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.rc737782781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r737783676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/generic.nix b/pkgs/development/libraries/arrow-cpp/generic.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +  doInstallCheck = true;
> +  ARROW_TEST_DATA =
> +    if doInstallCheck then "${arrow-testing}/data" else null;
> +  PARQUET_TEST_DATA =
> +    if doInstallCheck then "${parquet-testing}/data" else null;
> +  GTEST_FILTER =
> +    if doInstallCheck then

null values get removed before calling `derivation`. Where as optionalString will be an empty string, which will persist. So they are actually different.
