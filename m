From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Add lib/static outputs, remove reference to gcc
Date: Tue, 15 Feb 2022 07:39:49 +0000
Message-ID: <131868.c1039949462@nixpkgs.nixlore.dev>
In-Reply-To: <131868@nixpkgs.nixlore.dev>
References: <131868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131868#issuecomment-1039949462
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that the gcc references are a result of [`-D_GLIBCXX_ASSERTIONS`](https://github.com/Exiv2/exiv2/blob/v0.27.5/cmake/compilerFlags.cmake#L44). This can be reproduced as follows:
```console
$ cat a.cc
#include <vector>
std::vector<int> v{0};
int main() { return v.back(); }

$ g++ a.cc -o a

$ g++ -D_GLIBCXX_ASSERTIONS a.cc -o b

$ diff -u <(strings a | grep /nix) <(strings b | grep /nix)
--- /dev/fd/63	2022-02-14 23:39:17.163610781 -0800
+++ /dev/fd/62	2022-02-14 23:39:17.164610885 -0800
@@ -1,5 +1,6 @@
 /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/ld-linux-x86-64.so.2
 /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
+/nix/store/2dv93bbc06c7zg866qid73j3r36zz3jx-gcc-10.3.0/include/c++/10.3.0/bits/stl_vector.h
 /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/lib/gcc/x86_64-unknown-linux-gnu/8.3.0/include
 /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/lib/gcc/x86_64-unknown-linux-gnu/8.3.0/include
 /nix/store/2dv93bbc06c7zg866qid73j3r36zz3jx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtbegin.o
```
