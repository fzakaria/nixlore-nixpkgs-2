From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 21:58:06 +0000
Message-ID: <118854.rc610142864@nixpkgs.nixlore.dev>
In-Reply-To: <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev> <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#discussion_r610142864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -1,22 +1,476 @@
> [...]
> +    ];
> +
> +    postPatch = ''
> +      substituteInPlace pyobjc-core/Modules/objc/libffi_support.h \
> +        --replace "ffi/ffi.h" "ffi.h"
> +
> +      for f in pyobjc-framework-*/pyobjc_setup.py; do
> +        cp pyobjc-core/Tools/pyobjc_setup.py "$f"

I think this copy will break things but I can't remember why.
