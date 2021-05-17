From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Mon, 17 May 2021 14:11:55 +0000
Message-ID: <123053.rc633566766@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151414@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633566766
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/netatop/netatop.service.patch b/pkgs/os-specific/linux/netatop/netatop.service.patch
> @@ -0,0 +1,7 @@
> +--- a/netatop.service
> ++++ b/netatop.service
> +@@ -11,3 +11,3 @@
> + ExecStopPost=@kmod@/bin/rmmod netatop
> +-PIDFile=/var/run/netatop.pid
> ++PIDFile=/run/netatop.pid

@aanderse  https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s13.html "It is *valid* to implement /var/run as a symlink to /run." (emphasis mine). That said, `/var/run` is still defined to exist as to ` ensure compatibility with systems and software using an older version of this specification.`. So it's still "legal" to use `/var/run`, yet systemd's gonna systemd and decided to annoy the user with endless warnings ;-)
