From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Tue, 28 Jun 2022 15:36:40 +0000
Message-ID: <147786.rc908634378@nixpkgs.nixlore.dev>
In-Reply-To: <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r908634378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asusctl/service.patch b/pkgs/tools/misc/asusctl/service.patch
> @@ -0,0 +1,27 @@
> [...]
> + Environment=IS_SERVICE=1
> +-ExecStartPre=/bin/sleep 2
> + ExecStart=/usr/bin/asusd
> ++StateDirectory=asusd
> + Restart=on-failure
> + Restart=always
> +-RestartSec=1
> ++RestartSec=4

I'd rather overwrite this within the nixos service than patch it.
