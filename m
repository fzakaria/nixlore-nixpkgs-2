From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.ipfs: Fix startup after unclean shutdown.
Date: Fri, 10 Sep 2021 11:57:57 +0000
Message-ID: <137113.c916847979@nixpkgs.nixlore.dev>
In-Reply-To: <137113@nixpkgs.nixlore.dev>
References: <137113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137113#issuecomment-916847979
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/ipfs/go-ipfs/issues/8407#issuecomment-915266567

Upstream doesn't seem very interested in solving the problem. We can switch this in for the proposed flag if it ever gets added but basically their stance is that since we have the API socket open (systemd socket activation will hold the unix or IP socket open and queue requests while we start up) it is reasonable that `ipfs config profile apply` hangs. There are some legitimate complex scenarios here that makes this difficult if not impossible to handle automatically.

So basically unless upstream does something to help out we have 2 main options:

1. Disable socket-activation and socket passing.
2. Implement this.

I much prefer the second option because socket activation provides a large number of features such as parallel startup, hitless restarts and gives us more control over the socket.

I agree that NixOS probably isn't the only distro to hit this issue, anyone who tries to do this type of configuration on startup will likely have the same problem. But until upstream fixes the problem this is the best we can do IIUC.
