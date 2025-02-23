From: "laurentS" <laurentS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Sun, 23 Feb 2025 02:47:41 +0000
Message-ID: <131353.c2676523451@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-2676523451
X-GitHub-Login: laurentS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `byobu-enable` and `bobu-launcher-install` (which seem to do the same thing) don't work currently, and instead immediately close the SSH connection. Changing the command installed in `.profile` from `byobu-launcher` to just `byobu` seems to work fine.

Since it's the second time I lock myself out of my server with this, here's how I fixed my ssh access after accidentally running `byobu-enable` at the prompt 🤦 :
```nix
  system.activationScripts.repair-byobu = {
    text = ''
      ${pkgs.gnused}/bin/sed -i 's/byobu-launch/byobu/' /root/.profile
    '';
  };
```
