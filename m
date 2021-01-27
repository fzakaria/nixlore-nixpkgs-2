From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 2.0.0 -> 3.0.0
Date: Wed, 27 Jan 2021 16:02:02 +0000
Message-ID: <110895.rc565430027@nixpkgs.nixlore.dev>
In-Reply-To: <110895.rc565348454@nixpkgs.nixlore.dev>
References: <110895@nixpkgs.nixlore.dev> <110895.rc565348454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110895#discussion_r565430027
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -115,6 +116,15 @@ in stdenv.mkDerivation rec {
> [...]
>      if doInstallCheck then "${parquet-testing}/data" else null;
> +  GTEST_FILTER =
> +    if doInstallCheck then let
> +      # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11398
> +      filteredTests = lib.optionals stdenv.hostPlatform.isAarch64 [
> +        "TestFilterKernelWithNumeric/3.CompareArrayAndFilterRandomNumeric"
> +        "TestFilterKernelWithNumeric/7.CompareArrayAndFilterRandomNumeric"
> +        "TestCompareKernel.PrimitiveRandomTests"

There was an extra `'` in the constructed filter variable. I corrected that.
The numbers should be fixed, please run it again.

I don't think we should block arrow for the entire arch because a test for a pretty advanced feature fails.
