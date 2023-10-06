From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: don't depend on build python
Date: Fri, 06 Oct 2023 07:27:28 +0000
Message-ID: <259109.c1750112948@nixpkgs.nixlore.dev>
In-Reply-To: <259109@nixpkgs.nixlore.dev>
References: <259109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259109#issuecomment-1750112948
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh `patchShebangs --host` can put in _build_ python?
> 
> EDIT: I didn't know the flag and don't really know cross stuff well, but it certainly looks surprising at a glance.

There's a patchShebangs in postPatch without any options which implies --build.

When patchShebang is done on a store path then --host is implied, but I like it explicit.

https://github.com/NixOS/nixpkgs/blob/4b58af2fcb4199e8d4e36584701cd6eac0e0b78f/pkgs/build-support/setup-hooks/patch-shebangs.sh#L79

The --update flag was added 3 months ago and this is actually the first use of it, very useful for fixing already patchShebanged scripts.
