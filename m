From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stdenv.hostPlatform != stdenv.buildPlatform` ----> `stdenv.isCrossCompiling`
Date: Fri, 16 Jul 2021 07:45:58 +0000
Message-ID: <130349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130349
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It think, there should be `stdenv.isCrossCompiling` to replace numerous `stdenv.hostPlatform != stdenv.buildPlatform`, `stdenv.hostPlatform.system != stdenv.buildPlatform.system`, `stdenv.hostPlatform.config != stdenv.buildPlatform.config` scattered across nixpkgs.

Besides the confusion of too  many forms to express the idea of cross-compilation, all of them are incorrect, because there is an exception of `i686` compiled on `x86_64`, which is obviously not cross-compilation

So it should be something like
```nix
isCrossCompiling = stdenv.buildPlatform.system != stdenv.hostPlatform.system &&
  !(stdenv.buildPlatform.isx86_64 && stdenv.hostPlatform.i686);
```

@matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130349
