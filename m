From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 16:43:25 +0000
Message-ID: <108262.c753643952@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753643952
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz I may be blind, but does Hetzner Cloud even have NixOS ISOs? IIRC I had to kexec into a NixOS after booting into an Ubuntu on Hetzner Cloud.

Regarding the note of @talyz: which ISO did you use @Thunderbottom ? If I use the same one, the issue may become reproducible.

On a first glance I couldn't find the culprit in the `strace` output :/ 

Tbh I don't think that we'll be really successful with more guessing, a few more ideas on how to isolate the issue:

* Is the issue reproducible on your local machine? AFAICS you have the same channel there, so you should get the same store-path at least.
* Also, can you reproduce this in a fresh VM? You can build one e.g. with a config like this:
``` nix
{
  vmname = { pkgs, ... }: {
 # your config here
  };
}
```

  Then build it with `nixos-build-vms vm.nix` and run it with `./result/bin/nixos-run-vms -K`. If it's reproducible, I'd be very happy if you could share the qcow2 image from `/tmp/vm-state-vmname`.
