From: "inmaldrerah" <inmaldrerah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Wed, 21 Aug 2024 07:21:58 +0000
Message-ID: <180175.c2301321572@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2301321572
X-GitHub-Login: inmaldrerah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `After` should be applied in reverse when stopping/restarting.

It seems currently [the switching script (the Perl version)](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L938) doesn't have such mechanisms, neither does [the Rust version](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1763). For the Perl script, it just `systemctl restart`s and then `systemctl start`s. Meanwhile the Rust version seems to be [waiting](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1785) all `restart` threads to finish before starting the `start` threads.

A probable solution to this is to use combine these two commands into one `systemctl restart`, as stopped services will just get started on `systemctl restart`, and systemctl/systemd should be able (?) to resolve these Before/After relations if we invoke the command in one go. That doesn't work. I don't know how to edit the Perl script. For the rust version, maybe removing that `block_on_jobs` and changing accordingly will be sufficient.

—— in case this is really the cause of the problem.

Edit: It seems I've made an over-complicated assumption.

Edit 2: It seems the problem is not solved, so maybe this would help?
