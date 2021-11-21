From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.zfs is broken
Date: Sun, 21 Nov 2021 17:43:15 +0000
Message-ID: <143872.c974862336@nixpkgs.nixlore.dev>
In-Reply-To: <143872@nixpkgs.nixlore.dev>
References: <143872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143872#issuecomment-974862336
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu, this bug was [fixed a month ago upstream](https://bugs.gentoo.org/816798), in the meantime I'm using:
```
nixpkgs.overlays = [
  (final: super: {
    # TODO: remove after liburing-2.1
    liburing = super.liburing.overrideAttrs (old: {
      src = super.fetchgit {
        url    = "http://git.kernel.dk/${old.pname}";
        rev    = "cb350a8989adbd65db574325d9a86d5437d800da";
        sha256 = "sha256-ZMev2RjiswuR9seVwHbnVUtnpaPW/XJbelBgvIuYiGg=";
      };
    });
  })
];
```
