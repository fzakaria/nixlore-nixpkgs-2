From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Thu, 08 Dec 2022 16:31:08 +0000
Message-ID: <194276.rc1043558031@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1043020145@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1043020145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1043558031
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -73,6 +71,7 @@
>  , buildType ? "Release"
>    # If set to true, builds the application as a self-contained - removing the runtime dependency on dotnet
>  , selfContainedBuild ? false
> +, useAppHost ? true

I'm working on source-builds for some packages, and I needed to disable it for newtonsoft-json (at least certain versions):

https://github.com/corngood/nixpkgs/commit/7cd787f64163f7aa9f3eabfaa9226002c8b05cc3
