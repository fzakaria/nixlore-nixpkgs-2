From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing tests on aarch64-linux
Date: Mon, 08 Nov 2021 13:06:27 +0000
Message-ID: <145022.rc744705625@nixpkgs.nixlore.dev>
In-Reply-To: <145022.patch.58524356c4af@nixpkgs.nixlore.dev>
References: <145022@nixpkgs.nixlore.dev> <145022.patch.58524356c4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145022#discussion_r744705625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -87,6 +87,16 @@ buildPythonPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      # https://github.com/sanic-org/sanic/issues/2298
>      "test_no_exceptions_when_cancel_pending_request"
> +  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
> +    "test_server_run"
> +    "test_host_port"
> +    "test_num_workers"
> +    "test_access_logs"

what are the underlying errors. I feel like a lot of these shouldn't be specific to aarch64
