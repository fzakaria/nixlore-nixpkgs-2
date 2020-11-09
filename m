From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Service starts up before network; and doesn't shutdown properly
Date: Mon, 09 Nov 2020 21:28:14 +0000
Message-ID: <103158.c724289029@nixpkgs.nixlore.dev>
In-Reply-To: <103158@nixpkgs.nixlore.dev>
References: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158#issuecomment-724289029
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does sound like it interacts poorly with shutdowns, but for things like k3s upgrades, it seems desirable.

I agree, I noticed when I reverted back to `process` just now, `nixos-rebuild switch` waited for the containers to stop.

> k3s should also be ordered after firewalld.service

I added that to the PR. I only saw your comment after submitting it.

>  I'm not sure the right solution there.

How about adding `k3s-killall.sh` and using it in `ExecStopPost` (`ExecStop` is called for restarts too)?
It's not perfect because this means one more file to keep in sync with upstream, but I don't see a better solution.
