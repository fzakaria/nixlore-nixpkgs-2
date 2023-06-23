From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Fri, 23 Jun 2023 09:49:24 +0000
Message-ID: <236367.c1604026644@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1604026644
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you've gone the opposite direction here. The question was "why do you need this". Your answer was effectively "Given that I've decided I need this, here is the theory to explain its existence." It's not yet shown that it's reasonable to need this

I think we are talking about different "this"es :)

I thought the question was "why do you need to use `unsafeDiscardStringContext`", and my answer was "because Nix's store-GC lacks a feature found in most memory-GCs".

I guess if the question was "why do you not want to pull `X-Restart-Triggers` paths into the closure", the answer seemed pretty obvious: save network bandwidth and disk space by reducing closure bloat.  Now, if you don't think that's a *good enough* answer, that's perfectly okay.  But it is a legitimate answer.
