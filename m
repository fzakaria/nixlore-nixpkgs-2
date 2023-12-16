From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sat, 16 Dec 2023 15:03:23 +0000
Message-ID: <239201.rc1428832765@nixpkgs.nixlore.dev>
In-Reply-To: <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1428832765
X-GitHub-Login: flokli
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

We only need to start timesyncd with `LD_LIBRARY_PATH` set like this if systemd-resolved itself is also enabled (`services.resolved.enable = true;`) too, right?

Otherwise nothing will honor the `SYSTEMD_NSS_RESOLVE_VALIDATE` env var that's set.

I think I'd prefer if we set this in the NixOS module (in `nixos/modules/system/boot/timesyncd.nix`), and only if resolved is enabled, rather than patching it in uncondtionally:

```
systemd.services.systemd-timesyncd.environment.LD_LIBRARY_PATH = if config.services.resolved.enable "${config.systemd.package.out}/lib" else "";
```

The other part of the patch should obviously stay as-is.
