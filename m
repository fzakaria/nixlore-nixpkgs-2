From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Wed, 10 Jun 2026 20:11:00 +0000
Message-ID: <250003.c4674029440@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-4674029440
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for providing debugging and help on this!

I've put following together, which seems to work for me:

```nix
boot.initrd.luks.devices."luks-rpool-XXX" = {
  # Default stops after two failed password attempts and drops to emergency shell
  crypttabExtraOpts = [ "tries=0" ];
};

# ZFS pool import runs in parallel and hits the 60s timeout; wait for password entry first
boot.initrd.systemd.services.zfs-import-rpool = {
  after = [ "cryptsetup.target" ];
  wants = [ "cryptsetup.target" ];
};
```

tbo, systemd Stage1 still needs further improvement and documentation for more advanced disk setups.
