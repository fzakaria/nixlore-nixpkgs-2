From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Mon, 14 Mar 2022 17:01:41 +0000
Message-ID: <162548.rc826182779@nixpkgs.nixlore.dev>
In-Reply-To: <162548.rc824483737@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.rc824483737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r826182779
X-GitHub-Login: IvarWithoutBones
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

Done :+1:
