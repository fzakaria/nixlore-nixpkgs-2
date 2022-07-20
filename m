From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Wed, 20 Jul 2022 20:28:27 +0000
Message-ID: <162548.rc926027277@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r926027277
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
> @@ -0,0 +1,70 @@
> [...]
> +    if [[ ! -f "${lockfilePath-}" ]]; then
> +        echo "Could not locate the lockfile! Consider setting \"dontDotnetValidateLockfile\""
> +        exit 1
> +    fi
> +
> +    lockfileVersion="$(jq ".version" < "${lockfilePath}")"
> +
> +    if (( "${lockfileVersion}" != 1 )); then

Newer dotnet (at least 6.0.7) generate lockfiles with version 2. I didn't encounter any changes that break this script, so you may consider extending the version check here.

```suggestion
    if (( "${lockfileVersion}" != 1 && "${lockfileVersion}" != 2 )); then
```
