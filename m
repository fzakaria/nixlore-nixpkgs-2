From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Fri, 11 Mar 2022 08:20:32 +0000
Message-ID: <162548.rc824483737@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r824483737
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
> @@ -0,0 +1,67 @@
> +# Validate a lockfile does not depend on any floating Nuget dependencies
> +# Note that all ranges other than floating resolve to the lowest available version by default
> +# See https://docs.microsoft.com/en-us/nuget/concepts/package-versioning#version-ranges for more information
> +dotnetValidateLockfileHook() {
> +    echo "Executing dotnetValidateLockfileHook"
> +
> +    if [ ! -f "${lockfilePath-}" ]; then

Non functional nit only.  Feel free to ignore! 

You do use this at the bottom of file already. 

Personally like to use bash '[[ ]]' instead of invoking 'test' '['
https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html#Bash-Conditional-Expressions

There are other places in the file if you decide to do something about this.
