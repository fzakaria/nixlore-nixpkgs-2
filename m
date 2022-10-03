From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Mon, 03 Oct 2022 19:39:17 +0000
Message-ID: <194276.rc986154518@nixpkgs.nixlore.dev>
In-Reply-To: <194276.patch.507eff880d1f@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.patch.507eff880d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r986154518
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -40,6 +41,12 @@ let
>      runtime = ".NET Runtime ${version}";
>      sdk = ".NET SDK ${version}";
>    };
> +
> +  packageDeps = mkNugetDeps {

this is more in-line with the output of a source-built sdk.  having to implement a list of functions of fetchNuget for a source-built sdk would be quite ugly.
