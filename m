From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Fri, 12 Aug 2022 18:16:16 +0000
Message-ID: <185327.rc944702077@nixpkgs.nixlore.dev>
In-Reply-To: <185327.patch.b7dbbc9c8fd1@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev> <185327.patch.b7dbbc9c8fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#discussion_r944702077
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -136,6 +136,9 @@ in stdenvNoCC.mkDerivation (args // {
>  
>        mkdir -p "$HOME/nuget_pkgs"
>  
> +      ${dotnet-sdk}/bin/dotnet tool restore

Is there a way to specify the location to restore to? If not, we should probably symlink instead of copying below this.
