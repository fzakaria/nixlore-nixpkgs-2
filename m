From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Thu, 09 Jun 2022 12:46:33 +0000
Message-ID: <176892.rc893458608@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc892624896@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc892624896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r893458608
X-GitHub-Login: infinisil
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

(from discussing with @layus) It's not directly related to gcc headers, because clang is used to build this package, but actually llvm reuses the headers from gcc, so it is related indirectly after all.
