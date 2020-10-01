From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Thu, 01 Oct 2020 09:52:44 +0000
Message-ID: <99043.c702024109@nixpkgs.nixlore.dev>
In-Reply-To: <99043@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#issuecomment-702024109
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit there [doesn't seem to be a libvirt-6.6.0 release](https://gitlab.com/libvirt/libvirt-perl/-/tags).

I just checked and `perlPackages.SysVirt` (6.3.0) does build correctly against `libvirt-6.6.0`. [Their commits](/nix/store/xr6566kc7yjgxlxhva7cqnh1kc8ls9yg-perl5.32.0-Sys-Virt-6.3.0) also indicate that the 6.3.0 perl bindings build against 6.6.0 and 6.7.0.  So I think the best course of action is to remove:

```
assert version == pkgs.libvirt.version; 
```
