From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Mon, 13 Jul 2020 20:44:06 +0000
Message-ID: <92936.rc453921153@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453308660@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453308660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453921153
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/yubikey-agent.service b/pkgs/tools/security/yubikey-agent/yubikey-agent.service
> @@ -0,0 +1,35 @@
> +[Unit]

I'm quite new to systemd, but I'm not sure that `yubikey-agent.socket` will work for us?  yubikey-agent doesn't listen on stdin, it listens on a named file, which doesn't seem compatible with allowing systemd to pass the socket in to yubikey-agent?  I've probably misunderstood something though.
