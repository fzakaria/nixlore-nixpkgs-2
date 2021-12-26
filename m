From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 26 Dec 2021 05:48:17 +0000
Message-ID: <95831.c1001109864@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1001109864
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, the running R process is owned by user `rstudio-server` instead of the intended user.

Who's the "intended user?" Generally with services they're run under a unique UID and GID to isolate them from other accounts on the system, and `DynamicUser` does this for us. We could parameterise a run user and group instead which would allow running as any specified user.

> We also might want to default www-address=127.0.0.1 in /etc/rstudio/rserver.conf, disallowing remote login by default. (I prefer to create an SSH tunnel rather than to run rstudio-server on the network.)

This would really be my preference too, but it would differ from the default upstream. I'm happy to do this for extra security if the change in behaviour isn't going to unduly confuse rstudio users.
