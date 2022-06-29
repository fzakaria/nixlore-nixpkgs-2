From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update kinfocenter.nix
Date: Wed, 29 Jun 2022 12:10:47 +0000
Message-ID: <179543.c1169903680@nixpkgs.nixlore.dev>
In-Reply-To: <179543@nixpkgs.nixlore.dev>
References: <179543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179543#issuecomment-1169903680
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kinfocenter` is a symlink that was pointing to `systemsettings5` in a path that doesn't exist (and overwritten to a path that exists), then `systemsettings5` checks that argv0 ends with `kinfocenter` (more info on #178883). It's not a binary.
I tested your changes, and it still doesn't work (it still opens the system settings).
