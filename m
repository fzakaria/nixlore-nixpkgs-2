From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 10 Nov 2020 17:12:50 +0000
Message-ID: <102613.c724841576@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-724841576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to explicitly add Python to it. I find the names in the table bad because, except for setuptools, they don't define what type of dependencies they are. Thus, I am in favor of something like `pythonInstallDeps` or `pythonRuntimeDeps` to distinguish between build-time dependencies and test-time dependencies.

Hmm, I think the terminology might be confusing as we have mismatched terms (nix vs python).

Even in the `pythonInstallDeps` or `pythonRuntimeDeps`, I thought you were relating these to `setup_requires` and `install_requires`, and didn't release you  were talking about build and test-time dependencies.

I would prefer the term `Inputs` over `Deps`, to keep the number of "new but similar terms" to a minimum.

Personally, I would do the following mapping, keeping a preference for Nix related terminology (as python terminology is toolchain dependent):

| Nix-Python term | related mkDerivation Nix term | example |
| --- | --- | --- |
| pythonNativeInputs | nativeBuildInputs | cython |
| pythonRuntimeInputs | (current) propagatedBuildInputs | requests |
| pythonCheckInputs | checkInputs | pytest |

And then, in the documentation just have a chart of how these terms relate.
