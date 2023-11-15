From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.qiskit_0.41.1_=E2=86=92_0.4?= =?utf-8?q?4.1?=
Date: Wed, 15 Nov 2023 16:35:40 +0000
Message-ID: <247718.c1812875720@nixpkgs.nixlore.dev>
In-Reply-To: <247718@nixpkgs.nixlore.dev>
References: <247718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247718#issuecomment-1812875720
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The segfault causing brokenness of `qiskit-terra` tests seems to be related to `openblas` conflict between `scipy`/`numpy` and `symengine->flint`. The latter seems to be building an own version and if this is loaded prior to the `scipy` call it ends up failing. Using something like
```nix
(symengine.override {
  symengine = pkgs.symengine.override{
    flint = pkgs.flint.override{
      withBlas = false;
    };
  };
})
```

in qiskit-terra's `buildInputs` seems to fix the issue as a workaround, although I am not sure why the difference is there in the first place. @drewrisinger
