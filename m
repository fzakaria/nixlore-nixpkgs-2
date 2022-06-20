From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 20 Jun 2022 17:08:49 +0000
Message-ID: <173889.rc901869187@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc888418634@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc888418634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r901869187
X-GitHub-Login: IvarWithoutBones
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

I haven't experienced any issues with it so far, do you know of any specific problems? I should add, `patchelf` has been used on dotnet binaries before this PR as well, just not `autoPatchelfHook`.
