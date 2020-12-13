From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sun, 13 Dec 2020 14:11:58 +0000
Message-ID: <106689.c744013649@nixpkgs.nixlore.dev>
In-Reply-To: <106689@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#issuecomment-744013649
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I’ve looked a bit closer. I think the real reason this wasn’t working is that User and Group aren’t set on the units, so systemd assumes the unit will be run by root. Could you try setting those to see if it helps?
