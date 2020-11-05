From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 18:16:09 +0000
Message-ID: <102613.c722551426@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722551426
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With b273cacf01dc3ecca2c915a79eedc09ee98fa0c5 we could have the Python setup hook, and the wrapper hook read those files as well. That way, we effectively implement our own propagation entirely and don't use `propagatedBuildInputs` anymore at all.

That reminds me again. The issue right now is that the wrappers won't be generated. That is the main problem regarding backwards compatibility. But in case of `buildPython*` we could assign `propagatedBuildInputs` to `requiredPythonModules` as well, so that issue is solved.
