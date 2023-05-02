From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Tue, 02 May 2023 18:49:20 +0000
Message-ID: <229470.c1531980697@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1531980697
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a per-file registration. Two builds:
```
$ nix log -f. pkgsStatic.buildPackages.gccCrossStageStatic.cc | fgrep install-info |& unnix

if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/gcc.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/gccinstall.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/cppinternals.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/cpp.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-14.0.0/share/info/gccint.info; \
```
```
$ nix log -f. pkgsStatic.buildPackages.gccCrossStageStatic.cc | fgrep install-info |& unnix

if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/cpp.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/cppinternals.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/gcc.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/gccinstall.info; \
if /<<NIX>>/bash-5.2-p15/bin/bash -c 'install-info --version' >/dev/null 2>&1; then \
    install-info --dir-file=/<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/dir /<<NIX>>/x86_64-unknown-linux-musl-stage-static-gcc-12.2.0/share/info/gccint.info; \
```
Note how `.info` file order is slightly different here. I think we can work it around by removing and regenerating `dir` file with something like https://nixos.org/manual/nixpkgs/stable/#sec-gnu-info-setup and rely on shell globs to do sorting for us.
