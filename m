From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Thu, 24 Mar 2022 06:36:47 +0000
Message-ID: <156510.c1077285966@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1077285966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more thought, I'd personally rather revert this all, or at least moving the main libs out of `$out`.  Just a quick glance at `git grep 'openssl\.out'` showed that this move would cause lots of disturbance, and there are surely many other broken places not covered by this simple grep.  We could blame people for not using `getLib` instead, but this is the reality.

The current staging-next iteration shows over 800 commits, many of them pushed weeks ago... I don't think it's good to include this kind of breakage inside that workflow.  I'm not even sure this change is worth the breakage (fixup work), but that's perhaps personal, due to not much interest in static builds.
