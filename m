From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Tue, 19 Dec 2023 19:04:41 +0000
Message-ID: <239201.rc1431831068@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1428832765@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1428832765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1431831068
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0020-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch b/pkgs/os-specific/linux/systemd/0020-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
> @@ -0,0 +1,59 @@
> [...]
> +index c606461091..d5789188ee 100644
> +--- a/units/systemd-timesyncd.service.in
> ++++ b/units/systemd-timesyncd.service.in
> +@@ -26,6 +26,7 @@ CapabilityBoundingSet=CAP_SYS_TIME
> + # correct time to work, but we likely won't acquire that without NTP. Let's
> + # break this chicken-and-egg cycle here.
> + Environment=SYSTEMD_NSS_RESOLVE_VALIDATE=0
> ++Environment=LD_LIBRARY_PATH={{ROOTLIBDIR}}

Well, the problem is that this patch is applied unconditionally which means NSCD will always be disabled in systemd-timesyncd. In this case it needs to have a path to NSS libraries in LD_LIBRARY_PATH even if systemd-resolved is disabled. Currently I just added nssModules path to timesyncd. When resolved is disabled it still won’t be used because there is no entry in /etc/nsswitch.conf. What do you think?
