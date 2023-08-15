From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contributing: lower changelog to should
Date: Tue, 15 Aug 2023 00:11:18 +0000
Message-ID: <241475.c1678254310@nixpkgs.nixlore.dev>
In-Reply-To: <241475@nixpkgs.nixlore.dev>
References: <241475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241475#issuecomment-1678254310
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an update mistake i sometimes see is when a package references versioned dependencies -- like `electron_19` or `lua5_3` -- and an update fails to bump those when it should. the package may still build in whatever setup the author uses, but will fail in more unusual environments unless the versions are kept in sync, like cross compilation or running a gtk app outside of gnome.

i've cumulatively spent probably 4 hours debugging that sort of thing in the last year. in every case, i discovered the discrepancy by skimming a changelog, and in every case the offending commit/PR did not reference any changelog: i.e. the hours i spend on this likely decreases the more reliably contributors reference changelogs.

is that ~4 hours more or less than the cost of zealous changelog enforcement?... i can't say. maybe someone has some clever tooling solution that strikes a middle ground.
