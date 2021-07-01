From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Thu, 01 Jul 2021 14:46:04 +0000
Message-ID: <111616.c872308602@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-872308602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I suspect it depends on which symbols get added by glibc.
- Well, noone counts on a linker plugin being loaded against a different libc than the `ld` loading that plugin.  I'd say that's specific to Nix*, really.  Glibc should be quite resilient on upgrades but not on downgrades; `ld` is first and thus sets the libc, so the plugin experiences a libc downgrade.
- I'm not aware of such a possibility (and see up/down above), and the whole bootstrap succeeded for me.  The final stdenv or anything later shouldn't be affected by the hack.
