From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 19:57:45 +0000
Message-ID: <259039.c1747547818@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747547818
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't really like that comment. A program that actually gains capabilities by the file bits does run with `AT_SECURE=1`. But the problem is that the wrapper then sets ambient capabilities, which don't trigger `AT_SECURE=1` in the wrapped program (unlike the setuid case, where the check is based on effective UID != real UID).
