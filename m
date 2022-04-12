From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blas,lapack: amend libblas, libcblas, liblapack, liblapacke for darwin with mkl
Date: Tue, 12 Apr 2022 17:13:44 +0000
Message-ID: <168373.c1096986141@nixpkgs.nixlore.dev>
In-Reply-To: <168373@nixpkgs.nixlore.dev>
References: <168373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168373#issuecomment-1096986141
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this handled on Linux? 

On Linux, when `blasProvider` and `lapackProvider` are assigned to be `mkl`,
`${lib.get Lib blasProvider'}/lib/libblas.dylib`, `${lib.get Lib blasProvider'}/lib/libcblas.dylib`, `${lib.get Lib lapackProvider'}/lib/liblapack.dylib` and `${lib.get Lib lapackProvider'}/lib/liblapacke.dylib` do exist.

> Would it instead be smarter to rearrange the `mkl` derivation to put the libraries in the correct place?

Since `libblas` and `liblapack` variables are used throughout the file, I couldn't think of a better solution than the above.
