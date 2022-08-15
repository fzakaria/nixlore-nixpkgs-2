From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 18:29:32 +0000
Message-ID: <182409.c1215586657@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215586657
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> index e2f48f7d1c3..1e23b968629 100644
> --- a/pkgs/development/tools/omnisharp-roslyn/default.nix
> +++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -7,7 +7,7 @@
>  , stdenv
>  }:
>  let
> -  inherit (dotnetCorePackages) sdk_6_0;
> +  inherit (dotnetCorePackages) sdk_6_0 runtime_6_0;
>  in
>  buildDotnetModule rec {
>    pname = "omnisharp-roslyn";
> @@ -53,8 +53,8 @@ buildDotnetModule rec {
>    dontDotnetFixup = true; # we'll fix it ourselves
>    postFixup = (lib.optionalString stdenv.isLinux ''
>      # Emulate what .NET 7 does to its binaries while a fix doesn't land in buildDotnetModule
> -    patchelf --set-interpreter $(patchelf --print-interpreter ${sdk_6_0}/dotnet) \
> -      --set-rpath $(patchelf --print-rpath ${sdk_6_0}/dotnet) \
> +    patchelf --set-interpreter $(patchelf --print-interpreter ${runtime_6_0}/dotnet) \
> +      --set-rpath $(patchelf --print-rpath ${runtime_6_0}/dotnet) \
>        $out/lib/omnisharp-roslyn/OmniSharp
>    '') + ''
>      # Now create a wrapper without DOTNET_ROOT
> @@ -63,7 +63,8 @@ buildDotnetModule rec {
>      # likely will NOT want the .NET 6 runtime running it (as it'll use that to
>      # detect the SDKs for its own use, so it's better to let it find it in PATH).
>      makeWrapper $out/lib/omnisharp-roslyn/OmniSharp $out/bin/OmniSharp \
> -      --prefix LD_LIBRARY_PATH : ${sdk_6_0.icu}/lib
> +      --prefix LD_LIBRARY_PATH : ${runtime_6_0.icu}/lib \
> +      --set DOTNET_ROOT ${runtime_6_0}
>  
>      # Delete files to mimick hacks in https://github.com/OmniSharp/omnisharp-roslyn/blob/bdc14ca/build.cake#L594
>      rm $out/lib/omnisharp-roslyn/NuGet.*.dll
> ```
> 
> there may be a cleaner way, but this seems to work

I'm against using `--set` because in my case, I want to use .NET 7 (which wasn't used to build it but this program is explicitly made to work with future runtimes).

And what the .NET 7 SDK does is use the rpath and interpreter from the SDK, not the runtime so I'm against modifying the `patchelf` lines as well.
