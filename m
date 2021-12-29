From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner update to 2.286.0 with dotnet sdk 6.0
Date: Wed, 29 Dec 2021 06:27:25 +0000
Message-ID: <152387.rc776170519@nixpkgs.nixlore.dev>
In-Reply-To: <152387.patch.8b138c903187@nixpkgs.nixlore.dev>
References: <152387@nixpkgs.nixlore.dev> <152387.patch.8b138c903187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152387#discussion_r776170519
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -276,6 +273,34 @@ stdenv.mkDerivation rec {
> [...]
> +  # and copy result file into github-runner folder.
> +  # Inspired by passthru.fetch-deps in pkgs/build-support/build-dotnet-module/default.nix
> +  passthru.createDepsFile = writeShellApplication {
> +    name = "create-deps-file";
> +    runtimeInputs = [ dotnetSdk nuget-to-nix ];
> +    text = ''
> +      printf "\n* Setup workdir\n"
> +      workdir="$(mktemp -d /tmp/github-runner.XXX)"

Just for consistency:

```suggestion
      workdir="$(mktemp -d /tmp/${pname}.XXX)"
```
