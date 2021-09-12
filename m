From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Sun, 12 Sep 2021 14:20:50 +0000
Message-ID: <137512.c917645679@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-917645679
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ echo 'int main(void) { return 0; }' | clang -fstack-protector-strong -x c -o /dev/null -
mktemp: failed to create file via template '/dev/null.XXXXXX': Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

It seems `clang` will create a temp file before writing the final file. There is a option `-fno-temp-file` to disable this behavior:

```
-fno-temp-file          Directly create compilation output files. This may lead to incorrect incremental builds if the compiler crashes
```

But it does not work as expected:

```
$ echo 'int main(void) { return 0; }' | clang -fno-temp-file -fstack-protector-strong -x c -o /dev/null -
mktemp: failed to create file via template '/dev/null.XXXXXX': Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
