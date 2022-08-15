From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 16:45:25 +0000
Message-ID: <182409.c1215344720@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215344720
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just taking a look at this now...
> 
> ```
> $ OmniSharp
> A fatal error occurred. The required library libhostfxr.so could not be found.
> If this is a self-contained application, that library should exist in [/nix/store/wcwkk056467l32k7i0va6v6cz3jx91i2-omnisharp-roslyn-1.39.1/lib/omnisharp-roslyn/].
> If this is a framework-dependent application, install the runtime in the global location [/usr/share/dotnet] or use the DOTNET_ROOT environment variable to specify the runtime location or register the runtime location in [/etc/dotnet/install_location].
> 
> The .NET runtime can be found at:
>   - https://aka.ms/dotnet-core-applaunch?missing_runtime=true&arch=x64&rid=nixos.22.11-x64&apphost_version=6.0.0-preview.7.21317.1
> ```
> 
> I haven't put the sdk in my environment, but I would have expected this dependency to be handled with a wrapper or elf patch.

It isn't on purpose because the use cases for this are for when you already have .NET in your environment.
The old version of OmniSharp set DOTNET_ROOT to the .NET 6 runtime which has no SDK information available for it to do its analysis, and it is also compiled in a way that allows for running with either .NET 6 or .NET 7.

This is intended behavior as you'd only be running this program when you already have the .NET SDK in your path.
