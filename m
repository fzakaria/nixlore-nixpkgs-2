From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Sun, 12 Jul 2020 21:14:50 +0000
Message-ID: <93006.r446907988@nixpkgs.nixlore.dev>
In-Reply-To: <93006@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#pullrequestreview-446907988
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like it might be a reasonable change. Some considerations:

* If we want to separate out udev rules, perhaps a `udev` output makes sense? I just checked and [moolticute](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/moolticute/default.nix#L21) actually does this already, and [seabreeze](https://github.com/NixOS/nixpkgs/commit/5a93edc108d1761e4ebcb6d9089df89154ca8703) used to. The only reason to call this "lib" is FHS heritage, iinm, and a udev output feels more "typesafe", in a way.
* On the other hand, I suspect udev rules commonly trigger binaries, which will then be in their `bin` output, so we will anyways have that dependency in the majority of cases.

Either way, before merging this we need to make sure this doesn't break any packaged rules. Did you check that there is no derivation (besides bluez-qt) that packages its udev files into `bin`? I spotted [libmtp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libmtp/default.nix#L18) as a candidate with `nix-locate`, at least.
