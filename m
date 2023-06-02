From: "vito" <vito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_24: init at 24.0.5
Date: Fri, 02 Jun 2023 22:40:16 +0000
Message-ID: <225309.c1574399251@nixpkgs.nixlore.dev>
In-Reply-To: <225309@nixpkgs.nixlore.dev>
References: <225309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225309#issuecomment-1574399251
X-GitHub-Login: vito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to get this building with two small changes:
```patch
diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 5f76710e21a..51b74bbdf12 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -176,7 +176,7 @@ rec {
     nativeBuildInputs = [
       makeWrapper pkg-config go-md2man go libtool installShellFiles
     ];
-    buildInputs = plugins;
+    buildInputs = [ glibc glibc.static ] ++ plugins;
 
     postPatch = ''
       patchShebangs man scripts/build/
@@ -280,7 +280,7 @@ rec {
     cliRev = "v${version}";
     cliHash = "sha256-Z8bj+TsQVhoQav7+0MQz9Iy4VJCuSX/Cm+sWytev2ns=";
     mobyRev = "v${version}";
-    mobyHash = "sha256-Z8bj+TsQVhoQav7+0MQz9Iy4VJCuSX/Cm+sWytev2ns=";
+    mobyHash = "sha256-AKS1x0zo+FRpx2HXyM7I+PiwEZj/jCWebd5LIjLw9zc=";
     runcRev = "v1.1.7";
     runcHash = "sha256-reSC9j9ESjRigItBRytef78XBjmMGsqu0o9qcN2AstU=";
     containerdRev = "v1.7.1";
```
Guessing the duped hash was just a typo, took a bit to figure out!

Without adding `glibc`, building fails like so - guessing this was only working due to some kind of impurity before:

Logs
```
error: builder for '/nix/store/sif28jpm25b1n6r2c8ynli6ngxlaxxk8-docker-24.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > building
       > # github.com/docker/cli/cmd/docker
       > /nix/store/181ggl7y9szajk7hbj3drimkxw63ix1h-go-1.20.4/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: cannot find -lresolv: No such file or directory
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: cannot find -lpthread: No such file or directory
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: cannot find -ldl: No such file or directory
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: cannot find -lc: No such file or directory
       > collect2: error: ld returned 1 exit status
       >
       For full logs, run 'nix log /nix/store/sif28jpm25b1n6r2c8ynli6ngxlaxxk8-docker-24.0.2.drv'.
```
---

I spent some time trying to get the man pages to build, but it's a bit of a pain. The man page generation code is in a separate `./man/` Go module with an empty `go.mod` that doesn't declare its dependencies. Instead the upstream repo expects you to run `./scripts/docs/generate-man.sh`, which depends on the network.

I see a few options:

1. Just don't build man pages, which is a regression, but considering you can just use `--help` this seems to be the lesser evil to being stuck on Docker 20.
2. Statically commit generated man pages in this repo. Right now they're 17,424 lines of text in total. We'd have to make sure to re-generate these on every bump, and include man pages for each supported version.
3. Commit generated man pages to a separate, tagged repo. No more vendoring (yay!) but now there's another repo someone has to maintain (boo!).
4. Change things upstream.

Personally, my preference is 1 but I don't know if lack of man pages is a dealbreaker. When 4 happens we can always bring them back, and until then having them gone is pressure for someone (maybe even me) to fix it someday.

What do y'all think?
