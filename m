From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insufficient documentation about usage of services like mysql
Date: Wed, 28 Oct 2020 17:42:13 +0000
Message-ID: <101921.c718099465@nixpkgs.nixlore.dev>
In-Reply-To: <101921@nixpkgs.nixlore.dev>
References: <101921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101921#issuecomment-718099465
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix by itself is just a package manager: if you run `nix-env -i ...` it will install binaries, docs and systemd units, etc. in your profile, but nothing more. NixOS does what you looking for. If you are confused about the relation between Nix and NixOS read [this](https://nixos.org/features.html).

> Upon googling I found something configuraiton.nix file. But docs only mention it once without saying anything about its path and what is it.

`configuration.nix` is a NixOS thing. If you want to configure your service declaratively (meaning, writing down what you want your system to do in a text file) you want NixOS, but it's a different operating system which you'll have to install.
On the other hand, if you only care about managing the service with systemd, see this [answer](https://unix.stackexchange.com/questions/349199/how-does-nix-manage-systemd-modules-on-a-non-nixos) for how to install unit files in Ubuntu.
