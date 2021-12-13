From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 14:49:44 +0000
Message-ID: <150066.rc767826760@nixpkgs.nixlore.dev>
In-Reply-To: <150066.rc767732190@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.rc767732190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767826760
X-GitHub-Login: ezemtsov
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

It worked with the projects I tested, but in a real scenario I'd consider using [conditionals in msbuild](https://docs.microsoft.com/en-us/visualstudio/msbuild/msbuild-conditions?view=vs-2022).
This allows to use `ProjectReference` with relative paths for local builds outside of nix context, while using `PackageReference` for isolated nix builds.

For example:
```
  <ItemGroup Condition=" '$(ContinuousIntegrationBuild)'!='true' ">
    <ProjectReference Include="../foo/bar.fsproj" />
  </ItemGroup>

  <ItemGroup Condition=" '$(ContinuousIntegrationBuild)'=='true' ">
    <PackageReference Include="bar" Version="*" />
  </ItemGroup>
```
