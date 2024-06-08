From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot chroot to a different CPU architecture using `boot.binfmt.emulatedSystems`
Date: Sat, 08 Jun 2024 11:49:33 +0000
Message-ID: <160300.c2156003171@nixpkgs.nixlore.dev>
In-Reply-To: <160300@nixpkgs.nixlore.dev>
References: <160300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160300#issuecomment-2156003171
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on this, for now only trying to get a statically linked version of qemu into nixpkgs in #314998. 

My current workaround is to use a [qemu packaged based](https://github.com/jcaesar/sysflake/blob/1c364be92142330e64466de06219ac6443128ea9/pkgs/qemu-user.nix) on that PR, and then [setting](https://github.com/jcaesar/sysflake/blob/1c364be92142330e64466de06219ac6443128ea9/mod/binfmt.nix) `interpreter` and `wrapInterpreterInShell`. (`pkgs.pkgsStatic.qemu-user.override` can be replaced with `pkgs.pkgsStatic.callPackage …/qemu-user.nix`.)

[Edit:] The exact options to set may require some consideration. [see here](https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2237347334)
[Edit:] `pkgsStatic.qemu-user` is now in nixpkgs, so no more custom package definition is necessary, setting options alone is [enough](https://github.com/jcaesar/sysflake/blob/182ca2c66ff0d1bcd4ba5f3032cca97bbb32da59/mod/binfmt.nix). I still have an open PR for making that less noisy.
