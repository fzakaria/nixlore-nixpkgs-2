From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: add flight feature flag
Date: Fri, 05 Nov 2021 10:39:00 +0000
Message-ID: <144609.rc743552034@nixpkgs.nixlore.dev>
In-Reply-To: <144609.rc743210178@nixpkgs.nixlore.dev>
References: <144609@nixpkgs.nixlore.dev> <144609.rc743210178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144609#discussion_r743552034
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -126,27 +161,30 @@ in stdenv.mkDerivation rec {
> [...]
> -      # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11398
> -      filteredTests = lib.optionals stdenv.hostPlatform.isAarch64 [
> -        "TestFilterKernelWithNumeric/3.CompareArrayAndFilterRandomNumeric"
> -        "TestFilterKernelWithNumeric/7.CompareArrayAndFilterRandomNumeric"
> -        "TestCompareKernel.PrimitiveRandomTests"
> -      ];
> -    in "-${builtins.concatStringsSep ":" filteredTests}" else null;
> +    if doInstallCheck then

Done.
