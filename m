From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Tue, 22 Dec 2020 18:36:54 +0000
Message-ID: <107286.c749710417@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-749710417
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how to test this. I tried

```
nix-shell -I nixpkgs=/Users/dom/nixpkgs -p sundials
```

but got

```
strip is /nix/store/i1mccwrczhhacpk0jn58wmixqiqh1vkb-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib 
strip: can't process non-object and non-archive file: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/cmake/sundials/SUNDIALSTargets.cmake
strip: can't process non-object and non-archive file: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/cmake/sundials/SUNDIALSConfigVersion.cmake
strip: can't process non-object and non-archive file: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/cmake/sundials/SUNDIALSConfig.cmake
strip: can't process non-object and non-archive file: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/cmake/sundials/SUNDIALSTargets-release.cmake
patching script interpreter paths in /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1
strip is /nix/store/i1mccwrczhhacpk0jn58wmixqiqh1vkb-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples
bash: direnv: command not found
```

I tried

```
cd /nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial/
make
```

but got

```
[nix-shell:/nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial]$ make
make
/nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_analytic.c
error: unable to open output file 'ark_analytic.o': 'Permission denied'
1 error generated.
make: *** [Makefile:90: ark_analytic.o] Error 1
```
