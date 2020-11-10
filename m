From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 10 Nov 2020 18:26:18 +0000
Message-ID: <102613.c724882884@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-724882884
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python runtime deps are not required during build time and therefore should not be put in any buildInputs I'd argue. 

Yes, they are. During our build-time we also install Python packages, and for that it is needed. Unless we tell pip to ignore testing whether all install requirements are full-filled. And not patch/wrap executables. Its important to be clear which build-time we're talking about, from Nix point of view, or from Python point of view.

What you are suggesting is separating wheel-building from wheel-installing. That would be a larger change. This gets us closer to that as well. During wheel-building, the packages that are used for building should be in `nativeBuildInputs` and those that we link against (e.g. when compiling numpy) should be in `buildInputs`. `install_requires` are indeed not relevant then.
