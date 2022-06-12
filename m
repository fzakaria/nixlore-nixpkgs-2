From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot execute dotnet generated binary files on NixOS
Date: Sun, 12 Jun 2022 12:00:02 +0000
Message-ID: <166467.c1153142400@nixpkgs.nixlore.dev>
In-Reply-To: <166467@nixpkgs.nixlore.dev>
References: <166467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166467#issuecomment-1153142400
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as you see in the error, dotnet-sdk expects the framework to be found under `/usr`. This won't work on NixOS, since it doesn't use the standard FHS.

I see several approaches to fix this:
1. Just use `dotnet <your-app>.dll`. Every dotnet build generates a native binary and a platform-independant .dll file, which contains all logic. In the default framework-dependant build, the native binary does the equivalent to running `dotnet <your-app>.dll`
2. Configure your system to set either `DOTNET_ROOT` or `install_location`. This can be made into a NixOS module. But I don't think this fits the existing NixOS modules - no other compiler has a module, and I don't think global installation of such tools should be encouraged (instead using per-project `shell.nix` or similar)
3. Patch the SDK available in nixpkgs to generate binaries that are capable of finding the proper dotnet folder. This hovewer brings a lot of downsides - having to maintain complicated patches, and this will make dotnet applications generated on nixos different from the ones generated with main dotnet sdk. This will also require us to build SDK from source.
