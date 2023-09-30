From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Sat, 30 Sep 2023 17:44:52 +0000
Message-ID: <226692.r1651729044@nixpkgs.nixlore.dev>
In-Reply-To: <226692@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#pullrequestreview-1651729044
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not manage to get the bind mount trick working (entries were not appearing in the bootloader), so I used an override instead by copying the two files from nixpkgs:
```
  disabledModules = [ "system/boot/loader/systemd-boot/systemd-boot.nix" ];
  imports = [ ./systemd-boot.nix ];
```
