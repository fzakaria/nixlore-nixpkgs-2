From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Tue, 18 Jul 2023 13:06:46 +0000
Message-ID: <179136.c1640196706@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1640196706
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about extracting the shell script to somewhere else, maybe `nuget-to-nix.passthru`, and having `fetch-deps` just call that with the source dir as a shell argument? That way the script could be used as the first step of packaging, before even making an expression file.

---

Unrelated, running the shell script currently causes 800 MiB (half the closure!) of packages to be downloaded from NuGet, most of which seem to be native variants for every TFM.
https://github.com/NixOS/nixpkgs/blob/cd71c603a1d7a9624a83d31d7c06a76d9010da8e/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L291
https://github.com/NixOS/nixpkgs/blob/cd71c603a1d7a9624a83d31d7c06a76d9010da8e/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L129-L132
If this is just a blocklist for what ends up in `deps.nix` (the codegen output), can it strip the context i.e. `excluded_sources="${builtins.unsafeDiscardStringContext (lib.concatStringsSep " " sdkDeps)}"`? The same `dotnet-sdk` is already in the shell script's closure.
