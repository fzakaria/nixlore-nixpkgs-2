From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Wed, 17 Aug 2022 12:13:21 +0000
Message-ID: <182409.rc947854294@nixpkgs.nixlore.dev>
In-Reply-To: <182409.patch.ed3f454b74b0@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev> <182409.patch.ed3f454b74b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#discussion_r947854294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -1,31 +1,72 @@
> [...]
> +  dontDotnetFixup = true; # we'll fix it ourselves
> +  postFixup = (lib.optionalString stdenv.isLinux ''
> +    # Emulate what .NET 7 does to its binaries while a fix doesn't land in buildDotnetModule
> +    patchelf --set-interpreter $(patchelf --print-interpreter ${sdk_6_0}/dotnet) \
> +      --set-rpath $(patchelf --print-rpath ${sdk_6_0}/dotnet) \
> +      $out/lib/omnisharp-roslyn/OmniSharp
> +
> +  '') + ''

```suggestion
  postFixup = lib.optionalString stdenv.isLinux ''
    # Emulate what .NET 7 does to its binaries while a fix doesn't land in buildDotnetModule
    patchelf --set-interpreter $(patchelf --print-interpreter ${sdk_6_0}/dotnet) \
      --set-rpath $(patchelf --print-rpath ${sdk_6_0}/dotnet) \
      $out/lib/omnisharp-roslyn/OmniSharp

  '' + ''
```
