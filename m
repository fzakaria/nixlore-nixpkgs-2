From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Mon, 16 Jan 2023 05:54:56 +0000
Message-ID: <210977.c1383526232@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1383526232
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blas/lapack are already abstracted to allow swapping between implementations, you can override and specify what provider you need, e.g.,:
```
with import <nixpkgs> {
  overlays = [
    (_: super:
      with super; {
        blas = blas.override {blasProvider = mkl;};
        lapack = lapack.override {lapackProvider = mkl;};
      })
  ];
}; R
