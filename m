From: "Paolumaya" <Paolumaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 05 Aug 2025 18:24:16 +0000
Message-ID: <216245.c3156162330@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3156162330
X-GitHub-Login: Paolumaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I seem to have gotten it working: rather than `login`, it should be the relevant pam file for that method. (names of which I found with `find /nix/store/ -type f -name '*.pam' | sort | uniq`)

For sudo, replace `login` -> `sudo` in the above code.
For KDE's lock screen: `login` -> `kde`

It'd probably be possible to use the code for the fprintauth pam option as a base, and adapt it to howdy.
