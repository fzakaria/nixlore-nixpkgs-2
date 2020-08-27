From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis Add connection wait script to ensure connections can be made to redis
Date: Thu, 27 Aug 2020 09:53:34 +0000
Message-ID: <96453.c681847970@nixpkgs.nixlore.dev>
In-Reply-To: <96453@nixpkgs.nixlore.dev>
References: <96453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96453#issuecomment-681847970
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Redis appears to support systemd readiness notification, which would be more more efficient than polling. Can you see if adding `--supervised systemd` and setting Type=notify solves the problem for you?~

Edit: Actually, we already do this. In that case, either something is misconfigured here, or I guess this is possibly a Redis bug?
