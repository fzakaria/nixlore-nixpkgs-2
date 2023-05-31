From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Wed, 31 May 2023 07:56:03 +0000
Message-ID: <235041.rc1211244388@nixpkgs.nixlore.dev>
In-Reply-To: <235041.patch.3408b40fb5a2@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev> <235041.patch.3408b40fb5a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#discussion_r1211244388
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  projectFile = "";
> +
> +  buildPhase = ''
> +    dotnet tool install --tool-path $out/lib/${pname} ${nugetName}
> +
> +    # remove files that contain nix store paths to temp nuget sources we made

Shouldn't this be `find $out ....`? Otherwise this just deletes files from the temporary build directory, which shouldn't have any effect at this point in the build.
