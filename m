From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split dns with systemd-resolved + tailscale stop working after a deploy
Date: Mon, 25 Apr 2022 09:43:47 +0000
Message-ID: <104414.c1108336445@nixpkgs.nixlore.dev>
In-Reply-To: <104414@nixpkgs.nixlore.dev>
References: <104414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104414#issuecomment-1108336445
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danderson could you take a look into this?

I'm not entirely sure what tailscale is doing to configure itself in resolved setups (and to ensure it stays configured the way it is, both after networkd restarts and tailscale restarts).

If it's only editing `/etc/hosts`, it won't work, as resolved brings its own NSS module.
