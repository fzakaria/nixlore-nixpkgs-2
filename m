From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 13:45:20 +0000
Message-ID: <164664.c1080672166@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080672166
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yep! It's also definitely being found in the path, otherwise the call to `ocamlopt.opt` wouldn't happen.
> 
> So try removing `ocamlbuild` from your path and you’ll see that your patch does not change anything to the failure.

Could you explain why you are saying this? I don't understand why you would want to do this? I have removed `ocamlbuild` from my path, and as expected QuickChick fails to build the test program because it cannot find `ocamlbuild`, not because of linker issues.

Could you elaborate on why you think my patch should do nothing? I am able to reproduce the issues I'm having on my machine, and the issues are resolved with my patch. I would like to understand what you think the problem is, and what you think the solution should be.

```
$ make clean && make                                                                                                                                                                   
rm -f Test.vo
rm -f Test.vok
rm -f Test.vos
rm -f Test.glob
coqc Test.v
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
QuickChecking true
sh: line 1: ocamlbuild: command not found
File "./Test.v", line 3, characters 0-16:
Error: Could not compile test program


make: *** [Makefile:4: Test.vo] Error 1
```
