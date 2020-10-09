From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GitLab 13.0.14 -> 13.6.0
Date: Fri, 09 Oct 2020 17:41:27 +0000
Message-ID: <99116.c706315455@nixpkgs.nixlore.dev>
In-Reply-To: <99116@nixpkgs.nixlore.dev>
References: <99116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99116#issuecomment-706315455
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, restarting gitaly after starting gitlab seems to have done the trick — but it occurs again after the machine is rebooted. I suspect this is because the secret is [generated at gitlab's startup](https://github.com/NixOS/nixpkgs/blob/a4bbb8a5afda47496be6d37a0b81cb25f054eb09/nixos/modules/services/misc/gitlab.nix#L856) and changes every time. I suppose gitaly should only be started after it's generated in this case — I'll test if adding `after = ["gitlab.service"];` to gitaly is sufficient for this. EDIT: it is not, that introduces a dependency cycle.

We should fix this before merging, but I'm surprised that this seems to have been introduced with this version bump — maybe it's a race condition that existed beforehand but wasn't as likely to be triggered, and is now triggered by unrelated code taking longer or finishing faster.

@ofborg eval

(since the evaluation seems to have failed for unrelated reasons)
