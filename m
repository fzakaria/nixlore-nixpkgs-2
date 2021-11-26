From: "duzun" <duzun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Fri, 26 Nov 2021 16:30:29 +0000
Message-ID: <146384.c980108579@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-980108579
X-GitHub-Login: duzun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msackman thanks for sharing.
Meanwhile I’ve writen some scripts to ease handling bcache:
bcache-flush
bcache-mode-read
bcache-mode-write
bcache-status

My strategy is to use bcache in writethrough mode by default, but sometimes when I have intensive writes to switch it to writeback for a while, watch the status, flush to backing device when done or before reboot, and switch back to writethrough mode when done.

I can share my scripts if anybody is interested. They served me well during recovery for moving a few TB back and forth between HDDs.
