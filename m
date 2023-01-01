From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aiosmtplib: disable flaky test
Date: Sun, 01 Jan 2023 12:44:08 +0000
Message-ID: <208599.rc1059747573@nixpkgs.nixlore.dev>
In-Reply-To: <208599.patch.f7c5c47865d5@nixpkgs.nixlore.dev>
References: <208599@nixpkgs.nixlore.dev> <208599.patch.f7c5c47865d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208599#discussion_r1059747573
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
> @@ -36,6 +36,10 @@ buildPythonPackage rec {
>      trustme
>    ];
>  
> +  disabledTests = [
> +    "test_connect_via_socket_path"

Please add a comment about the issue with this test.

Works on [Hydra](https://hydra.nixos.org/eval/1788526?filter=aiosmtplib&compare=1788514&full=#tabs-still-succeed) and locally for me.
