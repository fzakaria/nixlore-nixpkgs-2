From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Fri, 18 Mar 2022 06:24:58 +0000
Message-ID: <163401.c1072069918@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1072069918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused as to why ofborg says this needs 5001+ rebuilds. The added `extraConfigFlags` is clearly guarded by a condition that is false for all of ofborg's evaluations.

Nevermind, I figured it out, have to set `extraConfigFlags` to `null` instead of `[]`.

This should no longer cause any rebuilds whatsoever.  In light of that, I have changed the base branch to `master`, since this won't have any effect on any of the builds that Hydra currently performs.
