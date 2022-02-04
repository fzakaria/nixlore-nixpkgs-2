From: "diogox" <diogox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Self-reference issue in builldGoModule
Date: Fri, 04 Feb 2022 20:41:19 +0000
Message-ID: <158158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158158
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside a `buildGoModule` derivation, I need to do the following in the `postInstall` phase:

```sh
wrapProgram $out/bin/targetBinary \
  --prefix PATH : "${makeBinPath [ pkgs.go ]}"
```

When trying to build, I get this error: 
```sh
error: output '/nix/store/z6crf0b68h8hsc3hpskpa00486ipc1la-targetBinary' is not allowed to refer to the following paths:
         /nix/store/wpqh40bxac7f8zi9wnywl7cbsmhm3a8w-go
```

From what I can gather, this happens because it's a "self-reference'. `go` being pointed at inside a `buildGoModules` is not allowed.

My question is: Does anyone know how I can fix or workaround this error?

Any help is appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158158
