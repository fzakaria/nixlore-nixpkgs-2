From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: mark broken if !stdenv.buildPlatform.canExecute stdenv.hostPlatform
Date: Sat, 05 Aug 2023 07:58:49 +0000
Message-ID: <246643.c1666432018@nixpkgs.nixlore.dev>
In-Reply-To: <246643@nixpkgs.nixlore.dev>
References: <246643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246643#issuecomment-1666432018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, this is still broken in situations where we don't have an emulator for the `hostPlatform`.  And `p11-kit` is an optional (not mandatory) dependency of its two primary downstream users (`nss` and `gnutls`).  So I'd like to bring this back at some point in the form of `broken = !emulatorAvailable`.

FWIW, the case where no emulator is available, for me, is `-march=octeon`, which QEMU doesn't support.  And the octeon extensions (unaligned loads, bit manipulation instructions, AES) are way way way more important to me than `p11-kit` is.
