From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner update to 2.286.0 with dotnet sdk 6.0
Date: Wed, 29 Dec 2021 06:21:55 +0000
Message-ID: <152387.rc776169212@nixpkgs.nixlore.dev>
In-Reply-To: <152387.patch.8b138c903187@nixpkgs.nixlore.dev>
References: <152387@nixpkgs.nixlore.dev> <152387.patch.8b138c903187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152387#discussion_r776169212
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -276,6 +273,34 @@ stdenv.mkDerivation rec {
> [...]
> +
> +      mkdir nuget_pkgs
> +
> +      printf "\n* Restore ${pname} dotnet project\n"
> +      dotnet restore src/ActionsRunner.sln --packages nuget_pkgs --no-cache --force --runtime linux-x64
> +
> +      printf "\n* Make deps.nix file\n"
> +      deps_file="/tmp/${pname}-deps.nix"

Maybe also allow passing the output filename as an argument to the script:

```suggestion
      deps_file=''${1-"/tmp/${pname}-deps.nix"}
      printf "\n* Make %s file\n" "$(basename "$deps_file")"
```

That way we could directly overwrite `deps.nix`:

```bash
$(nix-build -A github-runner.passthru.createDepsFile)/bin/create-deps-file \
  ./pkgs/development/tools/continuous-integration/github-runner/deps.nix
```
