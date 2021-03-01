From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 7.3.5 -> 21.0.0
Date: Mon, 01 Mar 2021 10:45:08 +0000
Message-ID: <114693.c787848443@nixpkgs.nixlore.dev>
In-Reply-To: <114693@nixpkgs.nixlore.dev>
References: <114693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114693#issuecomment-787848443
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `-P desktop,all-platforms` to both maven commands to build both profiles.

Previously a build on aarch64 (nix-on-droid) resulted in a x86_64 binary (as @samueldr mentioned) and now results in a proper aarch64 binary (`dbeaver: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/081f9rv8l22zhsns0gdw6mgpd5fcdffh-glibc-2.32-37/lib/ld-linux-aarch64.so.1 ...`).

I also added the missing runHook's to `buildPhase`/`installPhase`.
