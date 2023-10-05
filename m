From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 22:28:04 +0000
Message-ID: <259039.r1660862657@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#pullrequestreview-1660862657
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree this is beneficial and don't see any issues after a semi-thorough read (I didn't try to go and see for myself what glibc does on startup that musl doesn't though).

Three potential future ideas:
1. Ror most wrappers, we don't need to preserve ~any env vars. We could have a configuration option per wrapper that switches to a mode where only explicitly configured variables are preserved.
2. Maybe we could avoid going through exec()? If we could, we could avoid the thrice-damned capability handling across exec() that prevents one from simulating file capabilities. The reason I'm doubtful this is possible is that I don't think that /proc/self/exe ever gets repointed.
3. Maybe we could somehow actually simulate file capabilities?

Reviewed-by: robryk <robryk@users.noreply.github.com>
