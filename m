From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Sat, 16 Oct 2021 11:24:14 +0000
Message-ID: <141242.c944900672@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-944900672
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think `qemuSwtpm` is a good name for the option. Maybe a name such as `enableTPM` or `tpmSupport` would be better. Does anyone have any better suggestions?

I am in favor of keeping the `qemuSwtpm` name for now. This follows a similar name as the other QEMU only options (like `qemuPackage`, `qemuOvmf`, `qemuVerbatimConfig`).

Also, I am planning to do a refactor of this module where I will move all QEMU related options to a `virtualisation.libvirtd.qemu` submodule (https://github.com/NixOS/nixpkgs/pull/141115#discussion_r725510612), where this rename can happen to be more similar to other modules on NixOS. But for now using other name for this option would make this option the only one inconsistent.
