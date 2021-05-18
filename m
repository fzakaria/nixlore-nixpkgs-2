From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clickhouse-driver: unbreak
Date: Tue, 18 May 2021 22:29:38 +0000
Message-ID: <123553.rc634793793@nixpkgs.nixlore.dev>
In-Reply-To: <123553.patch.af3505ca328c@nixpkgs.nixlore.dev>
References: <123553@nixpkgs.nixlore.dev> <123553.patch.af3505ca328c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123553#discussion_r634793793
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-driver/default.nix b/pkgs/development/python-modules/clickhouse-driver/default.nix
> @@ -34,9 +39,30 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
> +  # some test in test_buffered_reader.py doesn't seem to return
> +  disabledTestPaths = [ "tests/test_buffered_reader.py" ];
> +
> +  pytestFlagsArray = [ "-n" "$NIX_BUILD_CORES" ];
> +
> +  # most tests require `clickhouse`

How was it previously succeeding with the tests enabled?
