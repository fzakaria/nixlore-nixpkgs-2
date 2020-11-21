From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Shrink closure by disabling zfs by default
Date: Sat, 21 Nov 2020 15:18:18 +0000
Message-ID: <104490.c731592804@nixpkgs.nixlore.dev>
In-Reply-To: <104490@nixpkgs.nixlore.dev>
References: <104490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104490#issuecomment-731592804
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the zfs integration (i.e. direct zvol support) is widely used.

That's not a reason to disable a feature.

Presumably the extra dependencies (like zfs) only make a difference for the libvirtd daemon.  What we should probably have is two packages, `libvirt` (with minimal dependencies), and `libvirtFull` (with all dependencies).  Most packages should depend on `libvirt` (because they only use the library to communicate with the daemon).  The `libvirtd` module should then default to the `libvirtFull` package for the daemon, and this package should be configurable.

If you don't want zfs, you could just set `virtualisation.libvirtd.package = pkgs.libvirt`.
