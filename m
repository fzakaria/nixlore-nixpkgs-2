From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Wed, 08 Dec 2021 21:49:45 +0000
Message-ID: <149715.c989224276@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#issuecomment-989224276
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking care of this :heart: 

> * How do I test these changes locally? Is there a way to instruct nix(OS) to use a local nixpkgs repo instead of the published one? I'm currently defining a new service in my config which is a copied version of the nixpkgs one. But this causes namespace conflicts.

The easiest way I found for reviewing changes to the jellyfin module is by using the [test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/jellyfin.nix).

For the automated way: `nix-build ./nixos/tests/jellyfin.nix`. This already runs the installation wizard, tests the login, adds a video and tests streaming it.

For the manual way, you can use `nix-build ./nixos/tests/jellyfin.nix -A driver`, and then `./result/bin/nixos-test-driver -I`, which will launch a Python command-line where you can start the VM, and execute commands. I like to disable the firewall in the test configuration, and use the environment variable `QEMU_NET_OPTS=hostfwd=tcp::8096-:8096` to be able to access Jellyfin from the host. Use `start_all()` in the Python shell for starting the VM.

If you want to add your version of the module to your system configuration, you can blacklist the "default" jellyfin module using [this nifty feature](https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Pre-flakes_2), then manually import the new jellyfin module, and put the new version of the jellyfin package in your overlay.

> * I'm assuming we need to wait until those upstream changes get released in an actual release so we can version bump?

Correct, you can mark this PR as draft to prevent an accidental merge.

> * I'm struggling with the config syntax a bit... Is there something for nix akin to the PIL for Lua?

The most recommended syntax tutorial I know is the [nix pills](https://nixos.org/guides/nix-pills/index.html). There is also a more descriptive approach in the [official Nix manual](https://nixos.org/manual/nix/unstable/expressions/writing-nix-expressions.html). [Here](https://nixcloud.io/tour/)'s also an interactive tour. In any case, feel free to ask questions.
