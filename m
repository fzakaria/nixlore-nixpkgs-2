From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 21:24:07 +0000
Message-ID: <259039.c1747662939@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747662939
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't really like that comment. A program that actually gains capabilities by the file bits does run with `AT_SECURE=1`. But the problem is that the wrapper then sets ambient capabilities, which don't trigger `AT_SECURE=1` in the wrapped program (unlike the setuid case, where the check is based on effective UID != real UID).

I've attempted to improve the comment to be more clear about this, but further feedback is very welcome.
