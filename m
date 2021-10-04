From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Mon, 04 Oct 2021 20:54:16 +0000
Message-ID: <124556.c933846941@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-933846941
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Golden tests
I've created a system for writing golden tests for makeCWrapper. I added tests to at least cover every type of argument. For the time being, I copy-pasted some of the testing logic from the patch-shebangs-test.

### Running the tests on Linux
```sh
git clone https://github.com/bergkvist/nixpkgs bergkvist-nixpkgs
cd bergkvist-nixpkgs
git checkout bergkvist/make-c-wrapper
nix-build pkgs/top-level/release.nix -A tests.make-binary-wrapper.x86_64-linux
```
### Example test
```c
// makeCWrapper /hello/world \
    --set PART1 HELLO \
    --set-default PART2 WORLD \
    --unset SOME_OTHER_VARIABLE \
    --set PART3 $'"!!\n"'

#include <unistd.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    putenv("PART1=HELLO");
    setenv("PART2", "WORLD", 0);
    unsetenv("SOME_OTHER_VARIABLE");
    putenv("PART3=\"!!\n\"");
    argv[0] = "/hello/world";
    return execv("/hello/world", argv);
}
```
Notice that the first comment serves as the input command (after `//` has been stripped away). Having both the input command and the generated code in the same file makes it easier to create new tests or modify existing ones.

The backslashes serve a dual purpose:
- Allow for writing the input command using more than one line
- Ensure that the input command remains a comment when using C syntax highlighting, in spite of being spread across multiple lines.
