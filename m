From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Thu, 02 Jul 2020 04:58:31 +0000
Message-ID: <91986.c652781752@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-652781752
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a walkaround, I ran the `dd` code path manually:

```bash
sudo dd if=/dev/zero of=/var/swap bs=1M count=$((1024 * 8 * 2))
sudo mkswap /var/swap
sudo systemctl restart var-swap.swap
```

The size you use for the dd command needs to **exactly** match the size set in the module, otherwise the module will [just call `fallocate` again](https://github.com/NixOS/nixpkgs/blob/48704fbd4fc4dc9660ab04f938048b4894ecb140/nixos/modules/config/swap.nix#L195-L197), ruining your work.
