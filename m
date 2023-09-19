From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Tue, 19 Sep 2023 04:58:53 +0000
Message-ID: <255783.c1724832664@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-1724832664
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [Unit]
> Description=rke2-cleanup
> DefaultDependencies=no
> Before=shutdown.target
> 
> [Service]
> Type=oneshot
> ExecStart=/usr/local/bin/rke2-killall.sh
> TimeoutStartSec=0
> 
> [Install]
> WantedBy=shutdown.target
> ```
> 
> Then you change the requires on the production service to point to the mounts. Obviously there's better solutions.

Sounds like a good solution to me.
