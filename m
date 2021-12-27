From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Mon, 27 Dec 2021 16:53:06 +0000
Message-ID: <152029.c1001653875@nixpkgs.nixlore.dev>
In-Reply-To: <152029@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#issuecomment-1001653875
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My one suggestion is that I think it now makes sense to make the config location configurable à la #131356, could you add this option?

@lunik1 @rhoriguchi Do you have a specific use case in mind for making the configuration path configurable? Maybe this *can* be integrated, but the `settings`-merging step makes symlinks and hardlinks impossible right now (due to [this line](https://github.com/NixOS/nixpkgs/pull/152029/files#diff-ccdc8494496fa82e2c07274c6267d2339b7f5223c89a36762cd1c59e2deec32aR94)).
It would be possible to accommodate for a dynamic path, but if there is no need for this, I'd prefer to keep it simple.


@aanderse Would it make sense to add a test for the service? I don't see a way to test the `merging`-step, but at least the initial start would be covered.
