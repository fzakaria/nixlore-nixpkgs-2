From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 11 Mar 2021 10:01:18 +0000
Message-ID: <115435.c796617973@nixpkgs.nixlore.dev>
In-Reply-To: <115435@nixpkgs.nixlore.dev>
References: <115435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115435#issuecomment-796617973
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin stdenv seems broken:
```
❯ nix-build https://github.com/nixos/nixpkgs/archive/staging-next.tar.gz -A stdenv
[...]
output '/nix/store/3j0j0i9n8dqi8pj8zn73mc62708rakj5-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/qvv2xw5da22lfgbj1zq4hhvh286i74f7-brotli-1.0.9-lib
error: build of '/nix/store/hx3521a727a73g127garwgxxrwqlp3r5-bootstrap-stage2-stdenv-darwin.drv' on 'ssh://illumination@flash.cons.org.nz' failed: output '/nix/store/3j0j0i9n8dqi8pj8zn73mc62708rakj5-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/qvv2xw5da22lfgbj1zq4hhvh286i74f7-brotli-1.0.9-lib
builder for '/nix/store/hx3521a727a73g127garwgxxrwqlp3r5-bootstrap-stage2-stdenv-darwin.drv' failed with exit code 1
```

PR here: #115498
