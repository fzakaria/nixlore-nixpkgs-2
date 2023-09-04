From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Mon, 04 Sep 2023 21:31:45 +0000
Message-ID: <252418.c1705713134@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1705713134
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the 3 commits are just part of adding this package. the sudo module's change is just a warning, IMO, this is just part of initializing the package.

By that logic, every PR would be squashed.  Not only does that remove (potentially useful) information from history, but it makes tooling strictly worse:
- anything smaller than a PR cannot be reverted except by hand ;
- `git` cannot tell which branches and/or individual commits were actually “merged” ;
- this breaks any development branch that's based on the squashed branch: for instance, I have a branch where I'm working on adapting NixOS' `sudo` module, which would need a manual rebase if you squash-merge.
