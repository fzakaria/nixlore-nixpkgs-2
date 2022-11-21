From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpcbind service fails breaking some tests
Date: Mon, 21 Nov 2022 19:04:20 +0000
Message-ID: <175339.c1322517798@nixpkgs.nixlore.dev>
In-Reply-To: <175339@nixpkgs.nixlore.dev>
References: <175339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175339#issuecomment-1322517798
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The real problem is that I am competent about neither rpcbind nor systemd-tmpfiles

You and I are in the same boat, friend :joy: I'm only rpcbind-aware as it applies to GlusterFS, so I don't count myself as an expert, either.

The only reason I feel confident enough to PR a fix is that all the pieces line up here and the passing tests make me think that this does indeed strike at the root cause. If NixOS is shipping with that tmpfiles configuration to bootstrap `/var/run`, then I think it makes sense for the downstream NixOS module to accomodate how NixOS is handling `/var/run`. So my initial instinct of patching upstream `rpcbind` _probably_ doesn't apply since distros are probably handling `/var/run` differently. 

I'll PR the change and we can see about additional feedback for us.
