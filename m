From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Thu, 07 Mar 2024 23:51:08 +0000
Message-ID: <254801.c1984797306@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1984797306
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we don't have to maintain multiple systems

If we have a switch in the nixpkgs `config`, we are also maintaining the same amount of complexity.

> has excellent kernel ABI backward compatibility

But is it also forwards compatible? The system value would be used to schedule remote builds. If we use the same tuple for all versions it could happen that FreeBSD 14 binaries are executed on a machine that uses an older version of FreeBSD. Would that work in all cases?
