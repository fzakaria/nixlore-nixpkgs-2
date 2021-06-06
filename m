From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Sun, 06 Jun 2021 18:53:30 +0000
Message-ID: <111616.c855444714@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-855444714
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/df708b7746130af6c5e0b586addb43a71ac8acad/pkgs/stdenv/linux/bootstrap-files/x86_64.nix#L14-L22
```
$ git checkout 224f1b428cf6d290a4c5901a2859e4717be60271 && awk '{print $3}' "$(nix-build pkgs/top-level/release.nix -Q -A stdenvBootstrapTools.x86_64-linux.dist)/nix-support/hydra-build-products"
HEAD is now at 224f1b428cf stdenv bootstrap: upgrade x86_64-linux bootstrap tools & use temporary new files
/nix/store/f77gy7yg6rdfp5ckwyayzy776njpcwgv-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
/nix/store/f77gy7yg6rdfp5ckwyayzy776njpcwgv-stdenv-bootstrap-tools/on-server/busybox

$ diff /nix/store/f77gy7yg6rdfp5ckwyayzy776njpcwgv-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz <(curl -s 'https://intranet.mayflower.de/s/XXTCb6MspFaJzPq/download/bootstrap-tools.tar.xz')
Binary files /nix/store/f77gy7yg6rdfp5ckwyayzy776njpcwgv-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz and /dev/fd/63 differ

$ diff /nix/store/f77gy7yg6rdfp5ckwyayzy776njpcwgv-stdenv-bootstrap-tools/on-server/busybox <(curl -s 'https://intranet.mayflower.de/s/XPNdMtjWTdiGGsG/download/busybox')
```
