From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db: fix build on Darwin and clang 16
Date: Wed, 05 Jul 2023 14:15:11 +0000
Message-ID: <241178.c1621852484@nixpkgs.nixlore.dev>
In-Reply-To: <241178@nixpkgs.nixlore.dev>
References: <241178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241178#issuecomment-1621852484
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcbuild creates a compatible “toolchain” that includes ctags, which uses `fetchsvn`. Dropping Subversion from the bootstrap would require either removing xcbuild from any of the things it builds (which is not necessarily a bad idea, but it’s a non-trivial amount of work) or updating ctags not to use `fetchsvn`. However, that seems like a separate issue.

This PR is not required for the stdenv bootstrap because nothing in the final stdenv depends on Berkeley DB. However, anything post-bootstrap that does will need these patches. That’s why this is one of the related (but not prerequisite) PRs in the tracking issue. I’m trying to address problems before the actual update is merged to minimize the amount of breakage.
