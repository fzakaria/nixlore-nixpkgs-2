From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Tue, 16 May 2023 16:33:29 +0000
Message-ID: <232250.c1550003408@nixpkgs.nixlore.dev>
In-Reply-To: <232250@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#issuecomment-1550003408
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean, I think i prefer it being an attrset instead of a list, because lexicographic order matter for libvirt, and merging list could lead to hard to track change in behavior. Whereas an attrset would avoid having to give name to those script.
This mean something like  ```virtualisation.libvirtd.hooks.qemu.foobar = "${pkgs.foo}/bin/bar"```
