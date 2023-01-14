From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/bootstrap-tools: move libstdc++ out of default library search path
Date: Sat, 14 Jan 2023 19:31:37 +0000
Message-ID: <209054.c1382895762@nixpkgs.nixlore.dev>
In-Reply-To: <209054@nixpkgs.nixlore.dev>
References: <209054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209054#issuecomment-1382895762
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regressed tests for bootstrap tarball building:

```
$ nix build --no-link -f ./pkgs/stdenv/linux/make-bootstrap-tools.nix
...
       > /nix/store/82k0qrddaa84i5nl3zv3f3bcadwwcxli-test-bootstrap-tools/bin/bar: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

I think it's a pure test issue. Test does not use any wrappers and assumes certain directory layout.

Looking.
