From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Sat, 26 Mar 2022 20:11:10 +0000
Message-ID: <152348.c1079766725@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1079766725
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run nixpkgs#nixpkgs-review rev HEAD` =>

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- perl532Packages.SysVirt
- perl534Packages.SysVirt

  2 packages failed to build:

- gtkd
- ocamlPackages.ocaml_libvirt

  20 packages built:

- docker-machine-kvm
- geany-with-vte
- germinal
- gtk-vnc
- kermit-terminal
- libosinfo
- libvirt
- libvirt-glib
- nixops_unstable
- osinfo-db
- osinfo-db-tools
- python310Packages.libvirt
- python39Packages.libvirt
- rubyPackages.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- spice-gtk
- termite (termite-unwrapped)
- usbredir
- vte

gtkd build fails because [ldc / ldc-bootstrap does not build](https://gist.github.com/mikroskeem/71792b1b2a6b286777e18d0ac7ab7dea). Been a case since I opened this PR I believe. Possible fix @ #163924 ?

ocamlPackages.ocaml_libvirt [build log](https://gist.github.com/mikroskeem/dc441cafeddbe63da7ef5f0dce700698)
