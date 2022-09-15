From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Thu, 15 Sep 2022 18:23:47 +0000
Message-ID: <190803.rc972302192@nixpkgs.nixlore.dev>
In-Reply-To: <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r972302192
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -117,6 +122,24 @@ stdenv.mkDerivation rec {
> [...]
>      # Convert a "stdenv.hostPlatform.system" to a dotnet RID
>      systemToDotnetRid = system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
> +
> +    tests = {
> +      version = testers.testVersion {
> +        package = finalAttrs.finalPackage;
> +      };
> +      smoke-test = stdenv.mkDerivation {

Please put a newline in between these.
