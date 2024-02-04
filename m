From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Sun, 04 Feb 2024 10:05:40 +0000
Message-ID: <258371.c1925672767@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1925672767
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @wahjava for [figuring out](https://github.com/systemd/systemd/pull/24734#issuecomment-1925440546) that this can be caused by having credentials that are larger than half the maximum size (1M) when using `ExecStartPre`. This causes systemd to write the credentials twice (once for `ExecStartPre` and once for `ExecStart`), which runs out of space and causes `Failed to set up credentials: Protocol error`. That's a great find.

However, it's not a perfect explanation. The original issue said:

> After bumping systemd from 253.6 to 254.3

But the PR which introduced this double-credential-writing behavior was released in 252. So the problem should have been evident before then? The size limit of 1M had been there long before that PR was introduced.
