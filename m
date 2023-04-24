From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set nixpkgs=${pkgs.path} when in pure eval mode
Date: Mon, 24 Apr 2023 11:01:27 +0000
Message-ID: <227910.c1519913037@nixpkgs.nixlore.dev>
In-Reply-To: <227910@nixpkgs.nixlore.dev>
References: <227910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227910#issuecomment-1519913037
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is actually a problem with this, NIX_PATH doesn't update after a nixos-rebuild switch, it requires restarting daemon or whatever. You should symlink pkgs.path to somewhere with `environment.etc` and then point the nixpkgs in NIX_PATH to that, that way it actually updates properly after a rebuild.
