From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Thu, 08 Dec 2022 17:25:28 +0000
Message-ID: <194276.rc1043628287@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1043020145@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1043020145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1043628287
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

One of the great things about nixpkgs is being able to easily patch or reconfigure any package used on your system.

I just used newtonsoft-json as a test case because it's simple and ubiquitous.  I don't plan on proposing any major changes until it can be done with a reasonable maintenance burden.

Surely anything that can be built from source should be.  The fact that you don't see the benefit of this makes me worry that it's an uphill battle.  I'd love to discuss that but it's a little off-topic for here.
