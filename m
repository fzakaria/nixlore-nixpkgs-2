From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Mon, 20 Sep 2021 19:29:38 +0000
Message-ID: <134758.c923223594@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-923223594
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be one more issue in hydra https://hydra.nixos.org/build/152904307/nixlog/1
```console
checking for references to /build/ in /nix/store/zpwcnd90shsvjrfc8nj88mz79vn0mqim-remote_java_tools_linux...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/zpwcnd90shsvjrfc8nj88mz79vn0mqim-remote_java_tools_linux/java_tools/ijar/zipper
  libstdc++.so.6 -> not found!
searching for dependencies of /nix/store/zpwcnd90shsvjrfc8nj88mz79vn0mqim-remote_java_tools_linux/java_tools/ijar/ijar
  libstdc++.so.6 -> not found!
searching for dependencies of /nix/store/zpwcnd90shsvjrfc8nj88mz79vn0mqim-remote_java_tools_linux/java_tools/src/tools/singlejar/singlejar_local
  libstdc++.so.6 -> not found!
  ld-linux-x86-64.so.2 -> not found!
autoPatchelfHook could not satisfy dependency ld-linux-x86-64.so.2 wanted by /nix/store/zpwcnd90shsvjrfc8nj88mz79vn0mqim-remote_java_tools_linux/java_tools/src/tools/singlejar/singlejar_local
autoPatchelfHook could not satisfy dependency libstdc++.so.6 wanted by /nix/store/zpwcnd90shsvjrfc8nj88mz79vn0mqim-remote_java_tools_linux/java_tools/src/tools/singlejar/singlejar_local
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
builder for '/nix/store/vfjl0fc75vqv0nln6jr1zmphi3dkwmvl-remote_java_tools_linux.drv' failed with exit code 1
```
propagated from 4.1.0 to 4.2.1
