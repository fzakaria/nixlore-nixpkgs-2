From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Tue, 04 Apr 2023 14:53:58 +0000
Message-ID: <222273.rc1157379744@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1157379744
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -204,6 +204,7 @@ backendStdenv.mkDerivation rec {
>  
>        mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
>        mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
> +      rm $out/host-linux-x64/libstdc++.so*

Hotfix for the regression. Otherwise we can't check if torch 2.0.0 works.
This is very ad hoc and it's OK, we'll keep an [open issue](https://github.com/NixOS/nixpkgs/issues/224646) to track a proper solution that we can ship later
