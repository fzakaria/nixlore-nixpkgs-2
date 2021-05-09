From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: disable problematic test on aarch64
Date: Sun, 09 May 2021 03:50:10 +0000
Message-ID: <122297.rc628828546@nixpkgs.nixlore.dev>
In-Reply-To: <122297.patch.7f428e89d7a8@nixpkgs.nixlore.dev>
References: <122297@nixpkgs.nixlore.dev> <122297.patch.7f428e89d7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122297#discussion_r628828546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -44,8 +44,15 @@ buildPythonPackage rec {
>      "--assert=plain"
>      "--strict"
>      "--tb=native"
> +  ] ++ lib.optionals (stdenv.isAarch64) [
> +    # test gets stuck in epoll_pwait on hydras aarch64 builders
> +    # https://github.com/MagicStack/uvloop/issues/412
> +    "--deselect" "tests/test_tcp.py::Test_AIO_TCPSSL::test_remote_shutdown_receives_trailing_data"

Using `--deselect`, since there are two test with the same name.
