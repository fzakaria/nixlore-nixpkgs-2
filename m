From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:18:00 +0000
Message-ID: <123053.rc633153024@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151414@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633153024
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

Yes, they are, at least on my system. However systemd warns about using /var/run and I wanted to suppress that warning.
I could live with the warning and remove that patch though, if you insist :-)
