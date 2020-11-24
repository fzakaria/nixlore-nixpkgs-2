From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix cross-compilation
Date: Tue, 24 Nov 2020 17:14:22 +0000
Message-ID: <104775.c733118418@nixpkgs.nixlore.dev>
In-Reply-To: <104775@nixpkgs.nixlore.dev>
References: <104775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104775#issuecomment-733118418
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is why `nix-build --argstr system 'x86_64-linux' -A pkgs.chicken` fails, this is the `defaults.make` file in the source.

```make
ifdef HOSTSYSTEM
C_COMPILER ?= $(HOSTSYSTEM)-gcc
CXX_COMPILER ?= $(HOSTSYSTEM)-g++
LIBRARIAN ?= $(HOSTSYSTEM)-ar # problematic line
else
C_COMPILER ?= gcc
CXX_COMPILER ?= g++
LIBRARIAN ?= ar
endif
```

The cross-compiled gcc is named `x86_64-unknown-linux-gnu-gcc-ar`, but the script looks for `x86_64-unknown-linux-gnu-ar` which fails.
