From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.FSharpData: 2.2.3 -> 4.1.1
Date: Sat, 05 Jun 2021 18:37:49 +0000
Message-ID: <125826.c855279069@nixpkgs.nixlore.dev>
In-Reply-To: <125826@nixpkgs.nixlore.dev>
References: <125826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125826#issuecomment-855279069
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125826` at 974a30ce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dotnetPackages.FSharpData

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/build-support/build-dotnet-package/default.nix:20:7:
```
   |
20 |       name = "${baseName}-${version}";
   |       ^
```
Near pkgs/top-level/dotnet-packages.nix:86:5:
```
   |
86 |     version = "4.1.1";
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/build-support/build-dotnet-package/default.nix:23:7:
```
   |
23 |       buildInputs = [
   |       ^
```
