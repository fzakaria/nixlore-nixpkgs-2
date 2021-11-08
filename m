From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing tests on aarch64-linux
Date: Mon, 08 Nov 2021 13:47:54 +0000
Message-ID: <145022.rc744739187@nixpkgs.nixlore.dev>
In-Reply-To: <145022.rc744705625@nixpkgs.nixlore.dev>
References: <145022@nixpkgs.nixlore.dev> <145022.rc744705625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145022#discussion_r744739187
X-GitHub-Login: thiagokokada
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

https://hydra.nixos.org/build/157553084/nixlog/1

I think at least some of them are related to timing errors, maybe because aarch64 is slower than x86_64 :thinking: (I don't know which machines are Hydra running for aarch64).
