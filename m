From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Tue, 17 Jan 2023 19:06:33 +0000
Message-ID: <210977.c1385915439@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1385915439
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tip. The override worked for me:
```
with import <nixpkgs> {
  overlays = [
    (_: super:
      with super; {
        blas = blas.override {blasProvider = mkl;};
        lapack = lapack.override {lapackProvider = mkl;};
      })
  ];
}; R.overrideAttrs (_: {MKL_THREADING_LAYER="GNU";})
```
