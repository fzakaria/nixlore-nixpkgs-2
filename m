From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Mon, 08 Jun 2020 14:27:34 +0000
Message-ID: <89806.c640658180@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-640658180
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for a quick reply @Ma27!

> Yes, this is an expected error, before this executable is usable on NixOS, we have to modify the ELF header accordingly: https://nixos.wiki/wiki/Packaging/Binaries

Yep, figured as much.

The only thing is I saw the [install phase](https://github.com/NixOS/nixpkgs/blob/7031335fe3fdec32d95b6fbd91ae91455f9c19a8/pkgs/applications/networking/remote/citrix-workspace/default.nix#L169) seems to be finding all executables, so I was not sure why only `wfica` was touched instead of all executables in the suite. Unless the issue is that `libPath` doesn't have the necessary dependencies, so patchelf doesn't replace all.

New and not very familiar with NixOs and patchelf, so obviously I'm missing something :)

> I'll probably need your help with testing :)

I'll try my best to help with this. Let me know what the best way to proceed is when you get a chance.
