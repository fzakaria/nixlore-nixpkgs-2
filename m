From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Sat, 01 Oct 2022 01:29:33 +0000
Message-ID: <191192.c1264188622@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1264188622
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
  pkgs = import <nixpkgs> {};
in
pkgs.mkShell.override { stdenv = pkgs.llvmPackages_14.stdenv; } {
  shellHooks = ''
    demo() {
      cat > main.c <<EOF
      int main(void) {
      }
    EOF
      set -x
      clang -Wall -Werror -Wextra -fsanitize=address main.c
      export NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE
      # Here I try all position to test a presence of a bug
      clang -U_FORTIFY_SOURCE -Wall -U_FORTIFY_SOURCE -Werror -U_FORTIFY_SOURCE -Wextra -U_FORTIFY_SOURCE -fsanitize=address -U_FORTIFY_SOURCE main.c -U_FORTIFY_SOURCE
      set +x
    }
  '';
}
```
```shell
$ nix-shell --run demo
+ clang -Wall -Werror -Wextra -fsanitize=address main.c
In file included from <built-in>:370:
<command line>:1:9: error: '_FORTIFY_SOURCE' macro redefined [-Werror,-Wmacro-redefined]
#define _FORTIFY_SOURCE 2
        ^
<built-in>:358:9: note: previous definition is here
#define _FORTIFY_SOURCE 0
        ^
1 error generated.
+ export NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE
+ NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE
+ clang -U_FORTIFY_SOURCE -Wall -U_FORTIFY_SOURCE -Werror -U_FORTIFY_SOURCE -Wextra -U_FORTIFY_SOURCE -fsanitize=address -U_FORTIFY_SOURCE main.c -U_FORTIFY_SOURCE
In file included from <built-in>:370:
<command line>:1:9: error: '_FORTIFY_SOURCE' macro redefined [-Werror,-Wmacro-redefined]
#define _FORTIFY_SOURCE 2
        ^
<built-in>:358:9: note: previous definition is here
#define _FORTIFY_SOURCE 0
        ^
1 error generated.
+ set +x
```
built-in seem to be internal specs of -fsanitize that require level 0 and command line seem to be fortify hardened flags
