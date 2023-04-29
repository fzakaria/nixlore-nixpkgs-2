From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot` not working in an `lxd` container
Date: Sat, 29 Apr 2023 08:27:41 +0000
Message-ID: <228764.c1528716847@nixpkgs.nixlore.dev>
In-Reply-To: <228764@nixpkgs.nixlore.dev>
References: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764#issuecomment-1528716847
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add the following two things:

- I can also confirm that doing `sudo nixos-rebuild switch` followed by `sudo poweroff`, and then booting the machine back up does get the correct profile setup, as @aanderse reported.

- I'm not able to confirm that `sudo nixos-rebuild boot` was ever working for me in my LXC container.  Looking at some of my previous system profiles, I see the same Nixpkgs commit hash being reused over and over again (corresponding to the bug you'd expect).  It is possible that `sudo nixos-rebuild boot` has never worked in an LXC container.  I don't have any ideas here, except that maybe the `${modulesPath}/virtualisation/lxc-container.nix` module is doing something bad?
