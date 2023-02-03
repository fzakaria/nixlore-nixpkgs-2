From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: init
Date: Fri, 03 Feb 2023 19:04:59 +0000
Message-ID: <214396.c1416280967@nixpkgs.nixlore.dev>
In-Reply-To: <214396@nixpkgs.nixlore.dev>
References: <214396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214396#issuecomment-1416280967
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are a few issues:

1. `/etc` on the rootfs is built on activation (i.e. in my understanding) too late in the boot process. systemd-repart should run before activation. 
2. We could create an `/etc` tree in the initrd via `initrd.systemd.contents` but then we have these files in the initrd where they IMO do not belong (and also systemd-repart does not expect them). Potentially we could even avoid overriding the unit by writing the configs to `sysroot/etc/repart.d` in the initrd before the actual sysroot is mounted.
3. We could get rid of the config DSL (i.e. the repart options) and instead only do something similar to oomd where we only have an `extraConfig`option. However, I'm not sure this would in the end be a better user experience. Why do you prefer that?
