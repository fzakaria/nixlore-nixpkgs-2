From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Sat, 18 Nov 2023 15:08:26 +0000
Message-ID: <229542.c1817533151@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1817533151
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winston0410 The idea is that you need a Linux builder to build the Linux VM. To overcome this, you can use the prebuilt Linux VM from the `nix run` command above. Run this in an other shell, add it to your `/etc/nix/nix.conf` and then build the Darwin generation. Once the build is done, you can stop the VM started imperatively. Your next generations will be able to use your declarative VM, but the first one can't, so you need to "bootstrap" the process.
