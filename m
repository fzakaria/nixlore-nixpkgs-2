From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Mon, 07 Feb 2022 16:09:20 +0000
Message-ID: <102613.c1031641578@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-1031641578
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will make `overrideAttrs` not work for `requiredPythonModules`

https://github.com/NixOS/nixpkgs/pull/102613/commits/6f845f7622dab936ff76a7c340134a54decd724f#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8bebR108-R163

If we `overrideAttrs` for `requiredPythonModules`, the old copy in `requiredPythonModules_` will still be used.

If we wait for #119942 to go in we could refer to `finalAttrs.requiredPythonModules` instead.
