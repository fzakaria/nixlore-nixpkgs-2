From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Fri, 24 Sep 2021 13:32:18 +0000
Message-ID: <139222.rc715615938@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r715615938
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    dontStrip = true;
> +
> +    configurePhase = args.configurePhase or ''
> +      runHook preConfigure
> +
> +      export HOME=$(mktemp -d)
> +      export DOTNET_CLI_TELEMETRY_OPTOUT=1
> +      export DOTNET_NOLOGO=1

These two `DOTNET_` environment variables can be moved outside as `mkDerivation` arguments.
