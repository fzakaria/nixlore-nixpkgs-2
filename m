From: "michaelbarrington" <michaelbarrington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting environment variables during bootctl setup
Date: Sun, 17 Oct 2021 14:34:03 +0000
Message-ID: <141715.c945136229@nixpkgs.nixlore.dev>
In-Reply-To: <141715@nixpkgs.nixlore.dev>
References: <141715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141715#issuecomment-945136229
X-GitHub-Login: michaelbarrington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, I came across a similar approach (effectively shadowing `systemd-boot.nix` with my own) in someone else's dotfiles and had hoped overlays would work instead to avoid a lot of copypasta; I now understand this only works with options. I agree, this isn't a bug, I must've applied the label by mistake. 

>  if it's not formatted GPT, I assume you're using MBR for whatever reason?

It is indeed GPT formatted and an EFI-based boot; the unique thing here is I'm booting off of a exfat-formatted USB key that contains the ESP, initrd/kerne bzimage, and the luks header, leaving the fixed storage (NVMe in my case) fully encrypted. I'll see if formatting it using a hybrid partition table (not totally sure offhand if or how this works with removable media).

I'll close this for now; I agree this is not really a bug and more some scree I've encountered owing to my rather unorthodox setup. Thanks again.
