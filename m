From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 14:08:43 +0000
Message-ID: <119110.c817843398@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-817843398
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about running ExecStartPre as root (with the `+`) and using

Better not to give root rights.
`systemd.tmpfiles.rules` automatically monitors directory permissions, and automatically fixes.

> What about [6f4bc2d](https://github.com/NixOS/nixpkgs/commit/6f4bc2d4724ecbe42b28eda4bb7f63ea3bbc43b5) combined with the other parts?

And needed return:
```
          redis:
            auth: '$(cat ${cfg.redis.passwordFile})'
```
