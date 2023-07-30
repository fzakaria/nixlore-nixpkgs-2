From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Sun, 30 Jul 2023 19:28:13 +0000
Message-ID: <244417.rc1278607316@nixpkgs.nixlore.dev>
In-Reply-To: <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1278607316
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,61 +2,58 @@
> [...]
> +  cargoHash = "sha256-69qdH7qlXS0zK9lFPbl0IPmh01N/aIseGLBL1BNAtP0=";
>  
> -  # Otherwise, there are errors due to the `abigen` macro from `ethers`.
> -  auditable = false;
> +  patches = [
> +    ./ignore-test-with-race-condition.patch
> +    ./ignore-tests-requiring-terminal.patch
> +  ];

Thanks for your work on getting the tests to pass! It seems that we still have failures on `x86_64-darwin`: https://github.com/NixOS/nixpkgs/pull/244417/checks?check_run_id=15408058168

In general, I think it is acceptable to disable the tests (maybe just on non-`x86_64-linux`) if it turns out too difficult to get them to pass; especially as radicle is currently still on an experimental version.
