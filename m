From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 21 Dec 2022 20:00:54 +0000
Message-ID: <192285.c1362025515@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1362025515
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've migrated an existing non-NixOS Pleroma install to this module by doing pretty much that, plus rewriting the config in Nix. 

The only problem was that the initial migration takes a while, and because it's run in `ExecStartPre`, it's subject to getting killed by Systemd before completion. Upping `TimeoutStartSec` might be a good idea in this module.
