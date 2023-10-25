From: "jim3692" <jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sys-kernel-debug.mount" fails when running `nixos-rebuild switch` in a Proxmox LXC
Date: Wed, 25 Oct 2023 13:19:26 +0000
Message-ID: <157918.c1779260400@nixpkgs.nixlore.dev>
In-Reply-To: <157918@nixpkgs.nixlore.dev>
References: <157918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157918#issuecomment-1779260400
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this to my `configuration.nix` and it did the trick.

```
  systemd.mounts = [{
    where = "/sys/kernel/debug";
    enable = false;
  }];
```
