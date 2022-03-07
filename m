From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Mon, 07 Mar 2022 16:34:32 +0000
Message-ID: <162548.rc820884870@nixpkgs.nixlore.dev>
In-Reply-To: <162548.rc818658704@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.rc818658704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r820884870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
> @@ -0,0 +1,67 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = lib.optionalString (nugetSha256 == null) ''
> +    echo "Please set nugetSha256 to the hash below!"
> +  '';
> +
> +  meta.description = "A lockfile containing the Nuget dependencies for ${pname}";

I would just inherit everything and overwrite description but whatever you like more.
