From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Fri, 12 Feb 2021 06:52:20 +0000
Message-ID: <112823.c778014281@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-778014281
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse If `/var/lib` isn't persistent through boots, you should expect the UID mapping to be reset on reboot. Unless you have manually marked it as `neededForBoot`, it should be mounted after the activation script is run. Testing this shouldn't be difficult, just change some of the values in `/var/lib/nixos/uid-map` (and ensure `/etc/passwd` is not persistent), or add a new user which gets sorted (by name, alphabetically) before an existing one.
