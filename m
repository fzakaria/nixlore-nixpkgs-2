From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Sun, 21 Aug 2022 13:12:03 +0000
Message-ID: <186963.c1221543533@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221543533
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a few hours trying! For the life of me, I don't understand why `post-resume.service` is started in stage1!

Even when I add: 
```nix
systemd.services.post-resume.requisite = ["multi-user.target"];
```

`post-resume.service` still runs in stage1!

EDIT: https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/config/power-management.nix?rgh-link-date=2022-08-21T10%3A03%3A07Z#L70
