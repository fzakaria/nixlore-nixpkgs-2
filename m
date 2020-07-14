From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Tue, 14 Jul 2020 13:56:09 +0000
Message-ID: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related to #93082.

Presently when building singularity images, the `contents` (derivations) paths of the container are traversed, and each file found in `$content-n/bin` are symlinked to /bin.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/singularity-tools/default.nix#L80

The relevant code is:

```bash
for c in ${toString contents} ; do
  for f in $c/bin/* ; do
    if [ ! -e bin/$(basename $f) ] ; then
      ln -s $f bin/
    fi
  done
done
```

In the case multiple contents have the same binary the first is used and subsequent are skipped. 

I think it would be preferable if we used $PATH instead of symlinking to bin. To accomplish this we could instead traverse the contents appending their paths and write that to a file in `.singularity.d/env` setting `SINGULARITY_PREPEND_PATH` in e.g. `env-nix.sh`. This ensures the nix `$PATH`s precede the default `PATH`.

Alternatively, if this seems like too much work for not enough gain, issuing a warning in the above for loop when an executable is masked would be advantageous for users.

@jbedo what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93122
