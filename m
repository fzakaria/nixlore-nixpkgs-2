From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: remove PrivateTmp for netdata-ipc
Date: Wed, 26 Jul 2023 15:24:24 +0000
Message-ID: <245538.c1652031698@nixpkgs.nixlore.dev>
In-Reply-To: <245538@nixpkgs.nixlore.dev>
References: <245538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245538#issuecomment-1652031698
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius netdatacli is part of the netdata package and uses /tmp/netdata-ipc socket file to communicate with netdata service running in background. When PrivateTmp is enabled, systemd creates a new filesystem namespace for the service and mounts a new /tmp in it, so other processes will not be able to see it. As a result, netdatacli will not be able to locate and connect to the socket, making this tool unusable.
> 
> ```
> $ nix-shell -p netdata
> $ sudo netdatacli ping
> uv_pipe_connect(): no such file or directory
> Make sure the netdata service is running.
> ```

I don't think this is the good solution then, the netdata IPC socket should be in the RuntimeDirectory of systemd and `netdatacli` should reach out via `/run/netdata/ipc` rather than `/tmp`.
