From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add option to make a self-contained build
Date: Tue, 26 Jul 2022 08:47:10 +0000
Message-ID: <182273.rc929695115@nixpkgs.nixlore.dev>
In-Reply-To: <182273.patch.19403a85d93d@nixpkgs.nixlore.dev>
References: <182273@nixpkgs.nixlore.dev> <182273.patch.19403a85d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182273#discussion_r929695115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
> @@ -4,8 +4,12 @@ makeWrapperArgs=( ${makeWrapperArgs-} )
>  # First argument is the executable you want to wrap,
>  # the second is the destination for the wrapper.
>  wrapDotnetProgram() {
> +    if [ "${selfContainedBuild}" != 1 ]; then

```suggestion
    if [ ! "${selfContainedBuild-}" ]; then
```
