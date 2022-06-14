From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Tue, 14 Jun 2022 23:18:18 +0000
Message-ID: <173889.rc897394967@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc888418634@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc888418634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r897394967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -47,6 +48,10 @@ in stdenv.mkDerivation rec {
>      lttng-ust_2_12
>    ]);
>  
> +  # Fixes cross
> +  nativeBuildInputs = [ autoPatchelfHook ];

hmmm. I am not sure we should run patchelf on .NET binaries. That usually causes trouble.
