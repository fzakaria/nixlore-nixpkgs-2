From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python[23]Packages:_propagate_overrides_of_pyth?= =?utf-8?q?on[23]_to_python[23]Pa=E2=80=A6?=
Date: Thu, 01 Sep 2022 03:51:10 +0000
Message-ID: <189110.r1092734583@nixpkgs.nixlore.dev>
In-Reply-To: <189110@nixpkgs.nixlore.dev>
References: <189110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189110#pullrequestreview-1092734583
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As is, this change does not fix the issue. I've tested this by attempting to build the following from the tree root:
```nix
(import ./. {
  overlays = [
    (self: super: {
      python3 = super.python3.override {
        packageOverrides = pyself: pysuper: {
          black = throw "test";
        };
      };
    })
  ];
}).black
```

This succeeds on master, as well as with this changed applied. With my suggestion applied, however, it fails as expected when overriding both `python3` and `python310`.

(P.S. Maybe we should move these attrs down to the other `pythonPackages` definitions now that they don't have to be in sync with the `python{2,3}` attributes?)
