From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 17:38:42 +0000
Message-ID: <102613.c722529569@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722529569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given Nixpkgs will be fixed directly, it will only create warnings for user packages, which is I think acceptable. Also, it is possible to check whether `requiredPythonModules` is set, and only warn when not set.

Note, however, this fixes only `buildPython*` usage, and not when using `mkDerivation` directly, unless a warning would also/instead be generated during build-time by `wrapPython`.
