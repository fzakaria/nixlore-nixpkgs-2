From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Sun, 04 Apr 2021 16:17:08 +0000
Message-ID: <102613.c813059277@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-813059277
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `requiredPythonModules`. As it is, it is only relevant for storing the runtime dependencies, such as for wrapping. 

During the build, `PYTHONPATH` is configured using Python's setup hook which considers the `hostOffset`. The pro of this is that it is a simple solution requiring only buildInputs to be set. The con is that it does not distinguish between build and check inputs.

The alternative is to specify specifically which Python inputs should be added when (as suggested by @jonringer). That would mean having hooks running at different phases to setup `PYTHONPATH` *as well as* `PATH`. In my opinion we would trespassing into `stdenv` space then. I would prefer to do this with multiple derivations instead (https://github.com/NixOS/nixpkgs/issues/118452#issuecomment-813006581).
