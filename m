From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Thu, 15 Sep 2022 21:37:33 +0000
Message-ID: <190803.rc972439701@nixpkgs.nixlore.dev>
In-Reply-To: <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r972439701
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -127,4 +150,4 @@ stdenv.mkDerivation rec {
>      mainProgram = "dotnet";
>      platforms = builtins.attrNames srcs;

Not really related to this PR, but this would be preferable:
```suggestion
    platforms = attrNames srcs;
```
`attrNames` is already in scope because of `with lib`.
