From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: change authorizedKeysFiles
Date: Sat, 01 Aug 2020 20:29:15 +0000
Message-ID: <94434.c667583324@nixpkgs.nixlore.dev>
In-Reply-To: <94434@nixpkgs.nixlore.dev>
References: <94434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94434#issuecomment-667583324
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin you should set like this:
```
services.openssh.authorizedKeysFile = lib.mkForce [ "/etc/ssh/authorized_keys.d/%u" "/var/data/gitea/.ssh/authorized_keys" ];
```
