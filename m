From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken kernels cannot be "unbroken" with overlays.
Date: Sun, 14 Nov 2021 10:48:32 +0000
Message-ID: <145307.c968266464@nixpkgs.nixlore.dev>
In-Reply-To: <145307@nixpkgs.nixlore.dev>
References: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307#issuecomment-968266464
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YellowOnion The Linux kernels were recently moved into the `linuxKernel` subattribute, with the top-level ones being merely aliases. The bcachefs module uses `linuxPackages_testing_bcachefs`, which is now an alias for `linuxKernel.packages.linux_testing_bcachefs` which uses `linuxKernel.kernels.linux_testing_bcachefs`.
You can override them by overriding that `linuxKernel` attribute, like so:
```
(final: super: {
  linuxKernel = super.linuxKernel // {
    kernels = super.linuxKernel.kernels // {
      linux_testing_bcachefs = [...];
    };
  };
} )
```
