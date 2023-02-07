From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm*-ce: wrap native-image to pass -H:CLibraryPath, misc improvements
Date: Tue, 07 Feb 2023 11:52:03 +0000
Message-ID: <215093.rc1098558771@nixpkgs.nixlore.dev>
In-Reply-To: <215093.patch.afb99ad5d444@nixpkgs.nixlore.dev>
References: <215093@nixpkgs.nixlore.dev> <215093.patch.afb99ad5d444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215093#discussion_r1098558771
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -50,6 +49,8 @@ stdenv.mkDerivation (args // {
>      runHook postInstall
>    '';
>  
> +  disallowedReferences = [ graalvmDrv ];

Just want to make sure that we don't have this issue anymore once we update the GraalVM/change something in the derivation.
