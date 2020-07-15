From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Wed, 15 Jul 2020 20:41:23 +0000
Message-ID: <92936.c658998399@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-658998399
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another update.  I've pulled in the systemd unit from https://github.com/FiloSottile/yubikey-agent/pull/43 but the relative path trick gave me the error: `Executable "yubikey-agent" not found in path "/nix/store/zzr1p57r1ii6y0gm7kycid0gkw1hskp3-systemd-245.6/bin/"` so I still need to substitute the nix store path into it.

I have removed baking in pinentry to PATH, except on macOS where we bake in pinentry_mac since there's no other choice.

I still haven't come up with a solution to reusing the gpg-agent pinentry selection (see https://github.com/NixOS/nixpkgs/pull/92936#discussion_r454628056).
