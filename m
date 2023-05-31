From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Wed, 31 May 2023 06:47:08 +0000
Message-ID: <235041.rc1211163998@nixpkgs.nixlore.dev>
In-Reply-To: <235041.patch.3408b40fb5a2@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev> <235041.patch.3408b40fb5a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#discussion_r1211163998
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      (fetchNuGet { pname = nugetName; inherit version; sha256 = nugetSha256; })
> +    ] ++ (nugetDeps fetchNuGet);
> +  };
> +
> +  projectFile = "";
> +
> +  buildPhase = ''
> +    dotnet tool install --tool-path $out/lib/${pname} ${nugetName}

This is missing a `runHook preBuild` at the beginning and a `runHook postBuild` at the end.

Also IMO this is really an `installPhase`, not a `buildPhase`. So I'd set `installPhase = ...` and `dontBuild = true;`.
