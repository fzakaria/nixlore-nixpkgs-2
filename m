From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sun, 19 Sep 2021 15:37:10 +0000
Message-ID: <136233.c922493138@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-922493138
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested this PR and the owncast service refuses to start. Upon checking `journalctl -xe | rg owncast` I found this:
> 
> ```
> sep 13 12:56:33 kiiro owncast[164300]: time="2021-09-13T12:56:33+03:00" level=fatal msg="failed to start/run the router listen tcp 0.0.0.0:80: bind: permission denied"
> ```
> 
> Isn't it better to just leave the port at the default 8080 and, if the user chooses to do so, use a reverse proxy for using owncast on port 80?
> 
> EDIT: works fine if I manually set the port above 1024.

You can use `AmbientCapabilities` in the `systemd` service to allow this software to bind to ports below `1024`, but this isn't recommended because it really should be behind a reverse proxy.
