From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.43 -> 0.3.45
Date: Fri, 04 Feb 2022 11:16:55 +0000
Message-ID: <157039.c1029894453@nixpkgs.nixlore.dev>
In-Reply-To: <157039@nixpkgs.nixlore.dev>
References: <157039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157039#issuecomment-1029894453
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some staring into `nix build -vvvvvvvv(etc)`, I think I found it. The dependency cycle isn't actually `lib` -> `jack`, it's `lib` -> `out` -> `jack`, where `lib` pulls in `out` because `share/pipewire/minimal.conf` references binaries in `out`, and `out` pulls in `jack` because `pw-jack` adds it to `LD_LIBRARY_PATH`. I'm guessing the easiest way might be to just move the configs into `out` instead of `lib`, because they're only used by the daemon anyway.
