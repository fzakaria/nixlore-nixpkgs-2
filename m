From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.FSharpFormatting: 2.9.8 -> 11.2.0
Date: Sun, 06 Jun 2021 18:15:07 +0000
Message-ID: <125974.c855439491@nixpkgs.nixlore.dev>
In-Reply-To: <125974@nixpkgs.nixlore.dev>
References: <125974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125974#issuecomment-855439491
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125974` at bfa89fbf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dotnetPackages.FSharpFormatting

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/build-support/build-dotnet-package/default.nix:20:7:
```
   |
20 |       name = "${baseName}-${version}";
   |       ^
```
Near pkgs/top-level/dotnet-packages.nix:177:5:
```
    |
177 |     version = "11.2.0";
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
