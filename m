From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.32 -> 0.3.33
Date: Fri, 06 Aug 2021 12:03:21 +0000
Message-ID: <132883.c894212517@nixpkgs.nixlore.dev>
In-Reply-To: <132883@nixpkgs.nixlore.dev>
References: <132883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132883#issuecomment-894212517
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there *are* indeed some config changes. Please build `pipewire` and `pipewire.mediaSession` and copy the .conf.json files from the nix-support directories in the result symlinks (result and result-mediaSession on my nix version) to `nixos/modules/services/desktop/pipewire`. If you get a permission error, just chmod+w the problematic files and try again. The files in the symlink are read-only and copying them to the module keeps that restriction so it's possible the files in the module can't be overwritten directly if the previous updater has been careless.
