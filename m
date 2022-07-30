From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build of pkgsCross.aarch64-multiplatform.openalSoft with pipewire fails
Date: Sat, 30 Jul 2022 12:15:22 +0000
Message-ID: <183774.c1200147278@nixpkgs.nixlore.dev>
In-Reply-To: <183774@nixpkgs.nixlore.dev>
References: <183774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183774#issuecomment-1200147278
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The header path detection comes from `cmake/FindOSS.cmake`:
```
$ cmake/FindOSS.cmake
find_path(OSS_INCLUDE_DIR
          NAMES sys/soundcard.h
          DOC "The OSS include directory"
)
```

Apparently `glibc` headers do provide `sys/soundcard.h` and confuse `cmake`.
