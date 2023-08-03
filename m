From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Thu, 03 Aug 2023 01:22:03 +0000
Message-ID: <246690.c1663163719@nixpkgs.nixlore.dev>
In-Reply-To: <246690@nixpkgs.nixlore.dev>
References: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690#issuecomment-1663163719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Independently of this pr, I'd like to leave you with something actionable.
To achieve your goal of making images more accessible, I can think of two avenues:
 - Improve documentation; make it more file based
 - Write a scaffolding tool for image configurations. 

Such a tool has the potential to be even easier to use than the otherwise still cryptic command line, while providing the user with a file that contains their image configuration for further improvement and later reuse.

```console
$ nixos image generate
> This wizard generates an image-configuration.nix file in $PWD

> Where would you like to run the image?
>  - ENTER for x86_64-linux, your current platform
>  - or type examples if you'd like to pick from the list of preconfigured platforms

Configured nixpkgs.hostPlatform = "x86_64-linux";

> Where would you like to build the image? (ENTER for x86_64-linux, your current platform)

Configured nixpkgs.buildPlatform = "x86_64-linux";

> What installation media?
> 1. sd image
> 2. netboot
> ...
> n. kexec tarball
1

Configured system.build.image = config.system.build.sdImage;

> Configuration generated in ./image-configuration.nix
> Build it with
>   nixos image build -f ./image-configuration.nix
```

And best of all it coexists with the NixOS configuration system instead of fighting it.
