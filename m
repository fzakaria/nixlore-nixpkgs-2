From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: Fix build with Go > 1.17
Date: Sat, 19 Nov 2022 22:40:39 +0000
Message-ID: <201947.rc1027153821@nixpkgs.nixlore.dev>
In-Reply-To: <201947.patch.2cd3223ea255@nixpkgs.nixlore.dev>
References: <201947@nixpkgs.nixlore.dev> <201947.patch.2cd3223ea255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201947#discussion_r1027153821
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -40,9 +40,12 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ pkg-config protobuf go-protobuf makeWrapper protoc-gen-go-grpc ];
>  
> -  vendorSha256 = null; #vendorSha256 = "";
> +  vendorSha256 = "sha256-jWP0oF+jZRFMi5Y2y0SARMoP8wTKVZ8UWra9JNzdSOw=";
>  
>    preBuild = ''
> +    # Fix inconsistent vendoring build error

Do we have an upstream issue reference for this?
