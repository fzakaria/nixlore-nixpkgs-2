From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 10 Nov 2020 17:33:17 +0000
Message-ID: <102613.c724853841@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-724853841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even in the pythonInstallDeps or pythonRuntimeDeps, I thought you were relating these to setup_requires and install_requires, and didn't release you were talking about build and test-time dependencies.

Yes, that was a *very* bad sentence of mine. Updated it.

So actually, there is no need whatsoever for specific Python inputs. We actually handle everything with the normal inputs to build things. The only reason for having `requiredPythonModules` is to keep a package working during runtime (by wrapping and patching). In `buildPython*` the `requiredPythonModules` get added to `buildInputs` just for convenience, otherwise you would have to list them twice. When not using `buildPython*` you need to set both `buildInputs` and the new `requiredPythonModules`. This "convenience" logic could be removed from `buildPython*`, but I don't think anyone gets happy with that either (it would break every package).

There are other builders that use `Deps`. My motivation to choose `Deps` is to exactly differentiate with the actual `Inputs` `mkDerivation` needs. But to be clear, this part I don't care so much about.
