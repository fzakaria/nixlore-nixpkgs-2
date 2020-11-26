From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add override qemu_full
Date: Thu, 26 Nov 2020 12:40:55 +0000
Message-ID: <94370.rc531002549@nixpkgs.nixlore.dev>
In-Reply-To: <94370.patch.f2e84260db34@nixpkgs.nixlore.dev>
References: <94370@nixpkgs.nixlore.dev> <94370.patch.f2e84260db34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94370#discussion_r531002549
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18870,6 +18870,7 @@ in
>    prototool = callPackage ../development/tools/prototool { };
>  
>    qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
> +  qemu_full = lowPrio (qemu.override { smbdSupport = true; cephSupport = true; });

I fear that we might have a feature drift by having to manage feature flags both here and in the QEMU derivation... Any ideas?
