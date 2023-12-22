From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add systemd hardening directives
Date: Fri, 22 Dec 2023 18:49:26 +0000
Message-ID: <255227.c1867984870@nixpkgs.nixlore.dev>
In-Reply-To: <255227@nixpkgs.nixlore.dev>
References: <255227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255227#issuecomment-1867984870
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gentoo unit file also specifies `ReadWritePaths`, don't we need them?

On NixOS postfix does not use these files - `/etc/mail/aliases.db`, `/etc/mail/aliases.cdb` and `/etc/mail/aliases.lmdb`.

@tomfitzhenry have you checked these parameters in work?
```
  ProtectHome = true;
  ProtectHostname = true;
  LockPersonality = true;
  PrivateMounts = true;
```
