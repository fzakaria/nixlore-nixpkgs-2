From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Tue, 16 Aug 2022 14:04:30 +0000
Message-ID: <182409.rc946821527@nixpkgs.nixlore.dev>
In-Reply-To: <182409.rc946757817@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev> <182409.rc946757817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#discussion_r946821527
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -1,31 +1,70 @@
> [...]
> +  dotnetBuildFlags = [ "--framework net6.0" ];
> +  dotnetFlags = [
> +    # These flags are set by the cake build.
> +    "-property:PackageVersion=${version}"
> +    "-property:AssemblyVersion=${version}.0"
> +    "-property:FileVersion=${version}.0"
> +    "-property:InformationalVersion=${version}"
> +    "-property:RuntimeFrameworkVersion=6.0.0-preview.7.21317.1"

> Can we get this from sdk_6_0=

This is hardcoded in the omnisharp-roslyn build, it isn't fetched from the environment at all:
https://github.com/OmniSharp/omnisharp-roslyn/blob/850d92b06c461746e047dd09c3612622a7733090/build.cake#L268

So I believe fetching it from `sdk_6_0` would be a mistake (and the correct version would need to be fetched from `runtime_6_0` actually, which is what I was doing initially but ran into some issues with that)
