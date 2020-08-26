From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Wed, 26 Aug 2020 11:44:19 +0000
Message-ID: <93431.c680828528@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-680828528
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please provide a case when this PR is needed? Which programs to use for test etc?

Use case for this is running `pulseaudio` as a client for `jackd`, you can verify that the audio is routed thru pulse -> jack with `pavucontrol` - check if there's `Jack sink` in `Output devices` tab.

Good program for testing both servers is `mpv`, with this setup you should be able to play audio with both `mpv -ao jack` and `mpv -ao pulse`.

Also check that the `jackd` hooks the correct soundcard via `systemctl status jack`.
