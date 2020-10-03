From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Sat, 03 Oct 2020 22:50:59 +0000
Message-ID: <98100.c703174133@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-703174133
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I did run into the same issue. I ended up abusing morphs post-key-upload commands to generate them: https://github.com/andir/infra/blob/627d5e124b0467d14aa4c9920b433c8d75ec675f/config/modules/ssh-unlock.nix#L64-L69

That probably doesn't work for many other people - unfortunately. We should think about adding a hook in the initrd-secrets-appender script to do such actions. Or more generically an pre-bootloader activation script section for similar things.
