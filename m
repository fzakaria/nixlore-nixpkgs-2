From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 11 Mar 2024 00:36:42 +0000
Message-ID: <248547.c1987438791@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987438791
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the problem where LD_LIBRARY_PATH behaves differently between Mac and Linux.
> 
> Could you please elaborate on this?
> 
> >

On macOS, shared libraries are referenced via absolute path by nix built executables, therefore they would not be affected by `LD_LIBRARY_PATH`. However, on Linux the shared libraries referenced via `DT_RUNPATH` would be affected by `LD_LIBRARY_PATH`. That is to say, even if we introduced `LD_FALLBACK_PATH`, the behaviors of `LD_LIBRARY_PATH` are still different between macOS and Linux.
