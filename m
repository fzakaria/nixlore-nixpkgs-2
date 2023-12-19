From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Tue, 19 Dec 2023 19:12:49 +0000
Message-ID: <239201.rc1431838830@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1428832765@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1428832765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1431838830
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

Actually, it looks like with the nssModules path added to systemd-timesyncd, everything works fine even without the patch because when NSCD fails to resolve the hostname, it falls back to modules from nsswitch.conf. In this case, systemd-resolved resolves the hostname fine because when loaded directly from timesyncd, it gets SYSTEMD_NSS_RESOLVE_VALIDATE=0. Disabling NSCD in systemd-timesyncd helps to save a few seconds, but now I'm not sure if it's worth it.
