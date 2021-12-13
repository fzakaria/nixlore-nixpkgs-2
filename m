From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 12:55:28 +0000
Message-ID: <150066.rc767732190@nixpkgs.nixlore.dev>
In-Reply-To: <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767732190
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -21,11 +21,22 @@
> [...]
> +# A list of derivations containing nupkg packages for local project references.
> +# Referenced derivations can be built with `buildDotnetModule` with `packNupkg=true` flag.
> +# Since we are sharing them as nugets they must be added to csproj/fsproj files as `PackageReference` as well.
> +# For example, your project has a local dependency:
> +#     <ProjectReference Include="../foo/bar.fsproj" />
> +# To enable discovery through `projectReferences` you would need to add a line:
> +#     <ProjectReference Include="../foo/bar.fsproj" />
> +#     <PackageReference Include="bar" Version="*" />

And this doesn't cause a conflict if both lines are present?
