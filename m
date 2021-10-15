From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Fri, 15 Oct 2021 06:21:37 +0000
Message-ID: <141596.c944033501@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-944033501
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my understanding of Nix is lacking. `vmTools` isn't a derivation, it seems to be just a set, so the following overlay isn't working:


`qemu-overlay.nix`
```
self: super:
{
  # virtualised hosts don't work with `-cpu max`
  vmTools = super.vmTools.overrideAttrs (oldAttrs: rec {
    qemu-common = import ./qemu_common_patched.nix {lib = self.lib; pkgs = self.pkgs;};
  });
}
```
