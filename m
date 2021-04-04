From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Sun, 04 Apr 2021 06:15:31 +0000
Message-ID: <118000.c812980718@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-812980718
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninjin Is there a reason these tests were not enabled in 1.3 and 1.5? It seems like we haven't been making a point of passing the entire test suite thus far.

I can confirm that we're failing the test suite, and in some surprising ways at that. Here's a full log of the build and test: https://gist.github.com/samuela/0ec53ddf0d80b583b3a24969a8699537. Note that the website truncates the full file, so you may need to download in order to see the test errors.

I haven't dug into all these errors just yet, but most concerning to me is that we have failures in LinearAlgebra. Numerical errors are possibly the most pernicious kind IMHO. Does anyone have any ideas how we could possibly be failing these? Is there something wrong with nixpkgs's versions of gmp/BLAS/LAPACK? The only change wrt 1.5 is that we use the nixpkgs version of gmp. Does anyone know if 1.5 has these issues as well?
