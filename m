From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Thu, 27 Apr 2023 12:13:34 +0000
Message-ID: <228355.c1525584969@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1525584969
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

Can you check that `/mnt-root/nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-integritysetup-generator` references (or is) a binary for the correct architecture? `file`, etc. (or even better: try to run the binaries yourself).

> One thing is that nix on the host is very slow with a possible IO/filesystem bottleneck among other things (antivirus I don't have control over?). 

Hm, alright but:

> Within the VM everything is blazing fast. I want to build a VM on the host once and then work more or less within the VM only.

Does that mean you want to run *without* the host nix store? In that case, it just makes sense to have a Nix store image or have it baked into your "whole system partition" (enabled by `useBootLoader = true;`)
