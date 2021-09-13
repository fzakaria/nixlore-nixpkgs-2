From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Mon, 13 Sep 2021 10:21:36 +0000
Message-ID: <136233.c918049308@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-918049308
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this PR and the owncast service refuses to start. Upon checking `journalctl -xe | rg owncast` I found this:
```
sep 13 12:56:33 kiiro owncast[164300]: time="2021-09-13T12:56:33+03:00" level=fatal msg="failed to start/run the router listen tcp 0.0.0.0:80: bind: permission denied"
```
Isn't it better to just leave the port at the default 8080 and, if the user chooses to do so, use a reverse proxy for using owncast on port 80?

EDIT: works fine if I manually set the port above 1024.
