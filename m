From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Wed, 08 Jun 2022 18:55:57 +0000
Message-ID: <176892.rc892752132@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc892624896@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc892624896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r892752132
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/patch-limits.diff b/pkgs/development/compilers/mozart/patch-limits.diff
> @@ -0,0 +1,10 @@
> [...]
> +@@ -36,6 +36,7 @@
> + #include <cstdint>
> + #include <ostream>
> + #include <functional>
> ++#include <limits>
> + #include <memory>
> + #include <cassert>
> +

I really don't known who the fault is... I tried various approaches but none worked, only this one.

Without the patch, we get many errors like this one
```
/build/mozart2-2.0.1-Source/vm/vm/main/smallint-decl.hh:42:17: error: no member named 'numeric_limits' in namespace 'std'
    return std::numeric_limits<nativeint>::min();
           ~~~~~^
```
