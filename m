From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: set correct name and version for derivation
Date: Sat, 25 Feb 2023 09:19:51 +0000
Message-ID: <218162.c1445038571@nixpkgs.nixlore.dev>
In-Reply-To: <218162@nixpkgs.nixlore.dev>
References: <218162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218162#issuecomment-1445038571
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be fixed in buildFHSUserEnv, don't you think?

@Atemu That makes sense.  I didn't do that for two reasons:

1. I want to backport this to 22.11, but I don't particularly want to deal with backporting a change to `buildFHSUserEnv`.
2. I thought there was a possibility that adding a version to `buildFHSUserEnv` could lead to some annoying bike-shedding back and forth.

How about this: 

1. We merge this PR in (as-is?).
2. I'll backport this PR to 22.11.
3. I'll open a follow-up PR to `buildFHSUserEnv` adding a `version` argument.
4. When (if?) that PR gets merged in, I'll send a follow-up PR to `anki-bin` switching it over to using the new `version` on `buildFHSUserEnv`.

How does that sound?
