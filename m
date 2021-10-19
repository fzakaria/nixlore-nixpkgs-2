From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Tue, 19 Oct 2021 15:44:47 +0000
Message-ID: <142218.c946855345@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-946855345
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the existing derivation, it probably won't be too difficult :)

Extending the module shouldn't be required, as we can pass the [flags it needs](https://github.com/NixOS/nixpkgs/blob/34590eea1ec939eaa7973a16a5623416d8824e97/pkgs/applications/blockchains/btcpayserver/default.nix#L37) to dotnet using the [`dotnetPhaseFlags`](https://nixos.org/manual/nixpkgs/unstable/#packaging-a-dotnet-application) arrays. We can also append to `makeWrapperArgs` for [it's wrapping](https://github.com/NixOS/nixpkgs/blob/34590eea1ec939eaa7973a16a5623416d8824e97/pkgs/applications/blockchains/btcpayserver/default.nix#L46), as `buildDotnetModule` already runs `makeWrapper` on all binaries.
