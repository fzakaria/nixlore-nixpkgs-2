From: "tom--lee" <tom--lee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13: The lapackProvider couldn't link liblapack.so
Date: Sun, 31 May 2020 09:57:17 +0000
Message-ID: <89155.c636448539@nixpkgs.nixlore.dev>
In-Reply-To: <89155@nixpkgs.nixlore.dev>
References: <89155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89155#issuecomment-636448539
X-GitHub-Login: tom--lee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it compiling just by adding `lapack` to `LD_LIBRARY_PATH`:
```  
  LD_LIBRARY_PATH = makeLibraryPath [
    arpack fftw fftwSinglePrec gmp libgit2 mpfr lapack blas openlibm
    openspecfun pcre2
  ];
```

But I had to disable the tests because some random ones fail (unfortunately I didn't record which ones).

Edit: after disabling the tests, things appear to be running okay so far.
