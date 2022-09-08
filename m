From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2-unwrapped: unstable-2022-08-02 -> unstable-2022-10-03
Date: Thu, 08 Sep 2022 16:22:10 +0000
Message-ID: <187449.r1101039431@nixpkgs.nixlore.dev>
In-Reply-To: <187449@nixpkgs.nixlore.dev>
References: <187449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187449#pullrequestreview-1101039431
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 187449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- open-watcom-v2
- open-watcom-v2-unwrapped

`open-watcom-v2.passthru.tests` also pass.

---

Noticed that Darwin is broken because `dosbox -> SDL_compat (replacing the real SDL1) -> package was never made to work on Darwin`, and dosbox switched from the real SDL1 to SDL_compat in #180072. :slightly_frowning_face:

Edit: Fixing SDL_compat in #190390 exposed a problem in the OW wrapper which I'll fix in a follow-up PR, after both PRs are merged.

Edit 2: Wrapper PR: #191537

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
