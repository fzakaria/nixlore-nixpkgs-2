From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: bind Linux-PAM locales from pam-specific folder
Date: Sat, 11 Nov 2023 09:58:46 +0000
Message-ID: <249487.c1806769606@nixpkgs.nixlore.dev>
In-Reply-To: <249487@nixpkgs.nixlore.dev>
References: <249487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249487#issuecomment-1806769606
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka reported that this change broke `swaylock` user validation. Reporoducible on real `NixOS` and on `nixosTests.sway` test. Caused by `autoreconfHook269` clobber of `suid-wrapper-path.patch` (patches generated `Makefile.in`). Proposed the fix as: https://github.com/NixOS/nixpkgs/pull/266828
