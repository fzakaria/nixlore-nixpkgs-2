From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: config.networking.networkmanager.dns conflict
Date: Sat, 04 Mar 2023 02:36:18 +0000
Message-ID: <219438.c1454343348@nixpkgs.nixlore.dev>
In-Reply-To: <219438@nixpkgs.nixlore.dev>
References: <219438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219438#issuecomment-1454343348
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always use `networking.networkmanager.dns = lib.mkForce "none";`.

[Apparently](https://developer-old.gnome.org/NetworkManager/stable/NetworkManager.conf.html) network-manager enables the resolved integration by default anyway if resolved is detected, so we can probably drop the line from the resolved module.
