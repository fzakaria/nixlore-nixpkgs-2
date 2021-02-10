From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: specify provided hash as refspec in `git fetch` invocation
Date: Wed, 10 Feb 2021 20:28:58 +0000
Message-ID: <112645.c777008203@nixpkgs.nixlore.dev>
In-Reply-To: <112645@nixpkgs.nixlore.dev>
References: <112645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112645#issuecomment-777008203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like they force pushed to the `ccan` repo so the [commit](https://github.com/jmesmon/ccan/commit/1cebc0895d236bfc5cd6797d03e02c55c773ddf1) referenced in [illum 0.5](https://github.com/jmesmon/illum/tree/v0.5) is no longer in any branch.

I am surprised the commit is actually obtainable using Git, I heard that only commits pointed to by a ref can be fetched. But `git fetch https://github.com/jmesmon/ccan 1cebc0895d236bfc5cd6797d03e02c55c773ddf1` does in fact seem to work.

As my knowledge of how fetching in Git works comes from a hearsay that turned out to not be true, I am not sure I am a best person to review this. The only counterargument I see is that since the commit is not anchored by any ref and it might become garbage collected, so we might want to avoid relying on it.
