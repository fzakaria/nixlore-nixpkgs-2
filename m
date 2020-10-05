From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use gold linker to speedup build
Date: Mon, 05 Oct 2020 21:07:53 +0000
Message-ID: <98331.c703889587@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331#issuecomment-703889587
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But idk if LTO/PGO make local builds impossible or not.

LTO does not make local builds impossible. Well, not that I have found. It builds within reasonable time comparable to non-LTO Firefox. As for PGO, it is inherently nondeterministic to my understanding because the profile created depends on the system it is built on. It might be possible for the PGO profiles to generated and then distributed so the determinism problem is in a way solved, but I have not looked into whether Firefox's build system supports that. That being said I have not given PGO a serious attempt.

As for LTO support please see https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-703884398. It has a `common.nix` which supports it which depends on the linker being `lld` and compiler `clang`.
