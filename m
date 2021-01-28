From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Thu, 28 Jan 2021 10:00:38 +0000
Message-ID: <106759.c768939884@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-768939884
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit I was able to build `pkgsCross.aarch64-multiplatform.glibc` on staging (7e0ff70afd6d556eaa831e35a71f851a2eb9f3f2):

```
checking for references to /build/ in /nix/store/98c900mxzym3q8s1zby1h3ds0kwcknjw-glibc-2.32-35-aarch64-unknown-linux-gnu-bin...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
moving /nix/store/98c900mxzym3q8s1zby1h3ds0kwcknjw-glibc-2.32-35-aarch64-unknown-linux-gnu-bin/sbin/* to /nix/store/98c900mxzym3q8s1zby1h3ds0kwcknjw-glibc-2.32-35-aarch64-unknown-linux-gnu-bin/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/63wm3dsfdz9knzlxflycr8awvcdsjyr1-glibc-2.32-35-aarch64-unknown-linux-gnu-dev
patching script interpreter paths in /nix/store/63wm3dsfdz9knzlxflycr8awvcdsjyr1-glibc-2.32-35-aarch64-unknown-linux-gnu-dev
checking for references to /build/ in /nix/store/63wm3dsfdz9knzlxflycr8awvcdsjyr1-glibc-2.32-35-aarch64-unknown-linux-gnu-dev...
could not find build ID of /nix/store/2hh6m77rk1sjkwv5gdrqllv2v6qay0jf-glibc-2.32-35-aarch64-unknown-linux-gnu-static/lib/libmcheck.a, skipping
shrinking RPATHs of ELF executables and libraries in /nix/store/2hh6m77rk1sjkwv5gdrqllv2v6qay0jf-glibc-2.32-35-aarch64-unknown-linux-gnu-static
shrinking /nix/store/2hh6m77rk1sjkwv5gdrqllv2v6qay0jf-glibc-2.32-35-aarch64-unknown-linux-gnu-static/lib/libmcheck.a
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/2hh6m77rk1sjkwv5gdrqllv2v6qay0jf-glibc-2.32-35-aarch64-unknown-linux-gnu-static
checking for references to /build/ in /nix/store/2hh6m77rk1sjkwv5gdrqllv2v6qay0jf-glibc-2.32-35-aarch64-unknown-linux-gnu-static...
patchelf: wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/3azyqiq3ymdpvf6q9hcwnjr7cbippgvk-glibc-2.32-35-aarch64-unknown-linux-gnu-debug
patching script interpreter paths in /nix/store/3azyqiq3ymdpvf6q9hcwnjr7cbippgvk-glibc-2.32-35-aarch64-unknown-linux-gnu-debug
checking for references to /build/ in /nix/store/3azyqiq3ymdpvf6q9hcwnjr7cbippgvk-glibc-2.32-35-aarch64-unknown-linux-gnu-debug...
/nix/store/q0ziclkbn0s06lnz00db2jracw0vn35n-glibc-2.32-35-aarch64-unknown-linux-gnu
```
