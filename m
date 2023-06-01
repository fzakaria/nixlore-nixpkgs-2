From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 01 Jun 2023 13:52:31 +0000
Message-ID: <235041.c1572095802@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1572095802
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me, it looks kind of similar to pythonPackages.* or jetbrains.* . All this tools are dependent on a particular technology (dotnet-sdk), and can be distinguished by this property.

The python docs say:

> This is then added to `all-packages.nix` just as any other application would be.
> 
> ```nix
> luigi = callPackage ../applications/networking/cluster/luigi { };
> ```
> 
> Since the package is an application, a consumer doesn't need to care about
> Python versions or modules, which is why they don't go in `pythonPackages`.

Rust is similar: `ripgrep` for example, is in all-packages.

The jetbrains tools have a ton of common stuff abstracted from the derivations, a single upgrade script, etc.  That's more along the lines of other things that come from a single source (e.g. `xorg.*`).

The top level packages use all sorts of build systems, and I don't see any examples of them being namespaced like this.
