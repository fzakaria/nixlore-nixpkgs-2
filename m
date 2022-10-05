From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Wed, 05 Oct 2022 08:46:27 +0000
Message-ID: <169613.c1268136872@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1268136872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on the config changes.

However, I assume we're also consuming memory too fast for oomd to react. Their [manpage](https://man7.org/linux/man-pages/man8/systemd-oomd.8.html) says:

> It is highly recommended for the system to have swap enabled for
       systemd-oomd to function optimally. With swap enabled, the system
       spends enough time swapping pages to let systemd-oomd react.
       Without swap, the system enters a livelocked state much more
       quickly and may prevent systemd-oomd from responding in a
       reasonable amount of time. See "In defence of swap: common
       misconceptions"[1] for more details on swap. Any swap-based
       actions on systems without swap will be ignored. While
       systemd-oomd can perform pressure-based actions on a system
       without swap, the pressure increases will be more abrupt and may
       require more tuning to get the desired thresholds and behavior.

Maybe we should give this VM some swap?
