From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Fri, 25 Aug 2023 10:20:14 +0000
Message-ID: <224636.c1693134224@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#issuecomment-1693134224
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the work on #224828, I found that `apptainer run` turns out to invoke a non-interctive Bash session, which results in a painful debugging experience. It's caused by the default runscript calling `/bin/sh`, which links to the non-interactive `runtimeShell` in images built by `singulatity-tools.buildImage`.

As most of the distributions (I have heard of) uses an interactive shell as its `/bin/sh`, would it be better if we link `bashInteractive` to `/bin/sh`? Would we care about the increasing closure size?
