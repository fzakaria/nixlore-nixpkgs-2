From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/initrd-network-ssh: fix with real initrd secrets implementation
Date: Sat, 12 Sep 2020 18:14:20 +0000
Message-ID: <91744.c691526183@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744#issuecomment-691526183
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I no longer remember what the `builtins.unsafeDiscardStringContext` was needed for; I worry a little about breaking working configs but it's probably fine to remove. I think it would be nice to still make `hostKeys = [ ./ssh_host_ed25519_key ]` work (although it's arguably a footgun), but if it doesn't then the [type of the option](https://github.com/NixOS/nixpkgs/blob/06fc2a6f95c5b49c54cc3cc342183ff279d8ac5b/nixos/modules/system/boot/initrd-ssh.nix#L44) should probably be updated. (Sorry for not getting to this sooner!)
