From: "tmward" <tmward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed build when installing Nix package manager from source
Date: Thu, 25 Mar 2021 15:51:25 +0000
Message-ID: <117389.c806986516@nixpkgs.nixlore.dev>
In-Reply-To: <117389@nixpkgs.nixlore.dev>
References: <117389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117389#issuecomment-806986516
X-GitHub-Login: tmward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for the script! I've been plugging away with a lot of trial and error since you shared it and got things to almost work:

It worked unmodified until it tried to install release-20.03 which had an out-of-date SHA256 sum for one of the packages so it would not continue.

I then thought, ok, let's use the latest release, 20.09. This, however, required nix version >= 2.2. I modified your script to use the latest 2.3 series nix. However, this needed a gcc with c++17 support so the build failed (since gcc 5.5 did not have that support). So, I used nix 2.2.2. This needed sqlite and libeditline, so I added those to your build script. I also made it put  `sandbox = false` in `nix.conf` since the nix 2.2 and up default to using it (and namespaces aren't enabled on this cluster). I made a few other tweaks to your script (it tried to unpack gcc even if it was skipping gcc build so errored since it wasn't download, fixed anything that shellcheck didn't like, fixed nix-env which needed `--cores` not `-j` to speed up build time, sanitized more env variables to ensure it built without being contaminated, etc.) Here is the updated version:
[bootstrap.diff.txt](https://github.com/NixOS/nixpkgs/files/6206025/bootstrap.diff.txt)

After all that modification, and waiting for lots of building time, everything installed... except nix! It built, but the tests are failing (it's trying to use `unshare` and like I said above, user namespaces are not enabled). Here's the tail of the build output:
```
running test tests/function-trace.sh... [FAIL]
    common.sh: line 89: unshare: command not found
    + set +x
    Tracing expression 'builtins.tryEval (throw "example")' failed. difference:
    2,8d1
    < function-trace entered undefined position at
    < function-trace exited undefined position at
    < function-trace entered (string):1:1 at
    < function-trace entered (string):1:19 at
    < function-trace exited (string):1:19 at
    < function-trace exited (string):1:1 at
    < 
53 out of 56 tests failed 
make: *** [mk/tests.mk:12: installcheck] Error 1
builder for '/n/home03/tmw28/nix/store/5h9vjjmvlkiacsamm8qfvbdzzlr0s64m-nix-2.3.10.drv' failed with exit code 2
error: build of '/n/home03/tmw28/nix/store/5h9vjjmvlkiacsamm8qfvbdzzlr0s64m-nix-2.3.10.drv' failed
```
Do you know how to, when trying to install nix, pass along the "--disable-seccomp-sandboxing" flag to the build for nix? I'm building nix with the following command;
```
nix-env --cores 20 -iA nix -f ~/nixpkgs
```
and my `nix.conf` has `sandbox = false` in it already. However, the nix that I build during tests still is trying to use sandbox and therefore fails. I just need to pass "--disable-seccomp-sandboxing " to the configure for nix but can't figure out how to do that. Thank you for the help!
