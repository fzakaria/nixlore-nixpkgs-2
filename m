From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Fri, 24 Sep 2021 13:38:25 +0000
Message-ID: <139222.rc715620628@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.84cb38342427@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.84cb38342427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r715620628
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/default.nix b/pkgs/misc/emulators/ryujinx/default.nix
> @@ -28,70 +15,40 @@ in stdenv.mkDerivation rec {
> [...]
> -
> -  installPhase = ''
> -    runHook preInstall
> -
> -    dotnet publish Ryujinx.sln \
> -      --no-build \
> -      --configuration Release \
> -      --no-self-contained \

`--no-self-contained` is removed and so does `discordchatexporter-cli`. Does it matter? Would it cause dotnet runtime to be copied to $out which bloats output size?

If this option is required, maybe we need to change the default wrapper and set them in default `dotnetFlags`.
