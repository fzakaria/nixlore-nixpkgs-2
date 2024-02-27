From: "dmuiX" <dmuiX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Tue, 27 Feb 2024 20:13:07 +0000
Message-ID: <246835.c1967516057@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-1967516057
X-GitHub-Login: dmuiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unsure if this helps you. I got the same error while setting up decryption via ssh on a raspi4.
i did not have any secret set but what seems to cause this error was quoting my hostkeys. So solution was to delete the quotes. 

```nix
  boot.initrd.network.ssh = {
    enable = true;
    port = 2222;
    shell = "/bin/cryptsetup-askpass";
    authorizedKeys = sshkeys;
    # hostKeys need to be written like that
    hostKeys = [ /boot/ssh_host_initrd_ed25519_key /boot/ssh_host_initrd_rsa_key ];
  };
```

but maybe its also enough to just delete this unnecessary secret.
