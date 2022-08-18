From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 22:01:37 +0000
Message-ID: <186963.c1220014942@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1220014942
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> nixosConfigurations.nixos-macbook.config.boot.initrd.systemd.contents."/lib/firmware"           
> error: attribute '/lib/firmware' missing
> ```

@PaulGrandperrin I cloned your flake, added `boot.initrd.systemd.enable = true;` to `nixos-macbook`, and I get:


```
nix-repl> nixosConfigurations.nixos-macbook.config.boot.initrd.systemd.contents."/lib/firmware"
{ enable = true; source = "/nix/store/m8gaz5dry2q4zpnbqr103kd15fvv4hnx-linux-5.18.16-modules-shrunk/lib/firmware"; target = "/lib/firmware"; text = null; }
```

And digging around, I cannot see this kernel module in the built initrd when I decompress & extract it.
