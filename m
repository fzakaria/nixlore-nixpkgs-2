From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.7.1.4 -> 0.7.3.1
Date: Tue, 11 Jul 2023 02:09:08 +0000
Message-ID: <242739.c1629992936@nixpkgs.nixlore.dev>
In-Reply-To: <242739@nixpkgs.nixlore.dev>
References: <242739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242739#issuecomment-1629992936
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for this!

The NixOS test is failing, as apparently kavita has increased the minimum jwt key length.

The module doc currently instructs the user to generate a 32-byte token, which is now not long enough, so this (as well as the test's key) should be updated. This should do the trick: `head -c 64 /dev/urandom | base64 -w0` (the `-w0` is to avoid breaking lines)

Could you please update the doc (`nixos/modules/services/web-apps/kavita.nix:27`) and the test (`nixos/tests/kavita.nix:12`)?

Thank you!
