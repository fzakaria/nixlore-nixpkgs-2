From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Fri, 11 Mar 2022 08:20:28 +0000
Message-ID: <162548.rc824483679@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r824483679
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
> @@ -0,0 +1,67 @@
> [...]
> +    if [ ! -f "${lockfilePath-}" ]; then
> +        echo "Could not locate the lockfile! Consider setting \"dontDotnetValidateLockfile\""
> +        exit 1
> +    fi
> +
> +    lockfileVersion="$(jq ".version" < "${lockfilePath}")"
> +
> +    if [ ! "${lockfileVersion}" -eq 1 ]; then

Non functional nit only.  Feel free to ignore! 

This is an arithmetic expression I like to use base builtin ''(( ))''
https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html#Shell-Arithmetic

There are other places in the file if you decide to do something about this.
