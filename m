From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.3.2 -> 0.4.0
Date: Tue, 05 Sep 2023 22:00:34 +0000
Message-ID: <252347.rc1316460681@nixpkgs.nixlore.dev>
In-Reply-To: <252347.patch.38e5440ae42a@nixpkgs.nixlore.dev>
References: <252347@nixpkgs.nixlore.dev> <252347.patch.38e5440ae42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252347#discussion_r1316460681
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/dioxus-cli/default.nix b/pkgs/development/tools/rust/dioxus-cli/default.nix
> @@ -1,29 +1,47 @@
> [...]
> +    "--skip=server::web::proxy::test::add_proxy"
> +    "--skip=server::web::proxy::test::add_proxy_trailing_slash"
>    ];
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/dx --version | grep "dioxus ${version}"
> +  '';

It's worth trying `passthru.tests.version = testers.testVersion { ... }` here.
