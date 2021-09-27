From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 27 Sep 2021 20:49:56 +0000
Message-ID: <107323.c928265728@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-928265728
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh one more consideration is whether the secrets should be tied to a version of the system profile. This is required for rollbacks, but has the downside of retaining secrets for longer. It should probably be configurable. Some choices may be: keep current generation only, keep one previous generation, keep secrets for each non-GCed generation. We should also remove secrets installed by the current generation that aren't in the new generation before switching.
I guess these secrets files can be confusing. The private root-owned ones we may want to keep around for longer, whereas for the installed ones, which are potentially not root-owned, we generally want to lean towards removing, because backups for rollback are the responsibility of `root`.
