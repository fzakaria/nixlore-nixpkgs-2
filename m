From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Fri, 24 Sep 2021 13:29:38 +0000
Message-ID: <139222.rc715613764@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r715613764
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, projectFile ? null
> +# The NuGet dependency file. This locks all NuGet dependency versions, as otherwise they cannot be deterministically fetched.
> +# This can be generated using the `nuget-to-nix` tool.
> +, nugetDeps ? null
> +
> +# Libraries that need to be available at runtime should be passed through this.
> +# These get wrapped into `LD_LIBRARY_PATH`.
> +, buildInputs ? []

We use `buildInputs` for build-time host dependencies everywhere. Using this name for runtime deps is counterintuitive.
I'd suggest `runtimeDeps` or `runtimeDependencies`.
