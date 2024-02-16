From: "Nick1296" <Nick1296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm_crb: probe of MSFT0101:00 failed with error 378
Date: Fri, 16 Feb 2024 17:59:04 +0000
Message-ID: <250166.c1948992758@nixpkgs.nixlore.dev>
In-Reply-To: <250166@nixpkgs.nixlore.dev>
References: <250166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250166#issuecomment-1948992758
X-GitHub-Login: Nick1296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry to reopen this issue but I have a very similar problem on nixos 23.11 on a Raspberry Pi 4.
The module `tmp-crb` is not found on kernel 6.1.21.2023.0405 (the current version of linux_rpi4 in the nixos23.11 branch)
As a workaround for now I am using the following code to allow missing kernel modules when rebuilding the kernel:
```
  nixpkgs.overlays = [
    (final: super: {
      makeModulesClosure = x:
        super.makeModulesClosure (x // { allowMissing = true; });
    })
  ];
```

I am not 100% sure that this is a nixpkgs issue, but I could not find any references to this problem on the Raspberry Pi 4 for now.
