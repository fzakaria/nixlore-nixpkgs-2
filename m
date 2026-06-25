From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Run nix-index after building packages
Date: Thu, 25 Jun 2026 15:32:34 +0000
Message-ID: <131641.c4801134426@nixpkgs.nixlore.dev>
In-Reply-To: <131641@nixpkgs.nixlore.dev>
References: <131641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131641#issuecomment-4801134426
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've written a short script to achieve something similar in my own NixOS configuration: https://github.com/me-and/nixcfg/blob/a1a0810bf0b19d353e36901c48483a695733b0bd/nixos/default/nix-index.nix

This assumes you're using NixOS and flakes, and you'd need to replace `pkgs.mypkgs.writeCheckedShellScript` with `pkgs.writeShellScript` to be able to drop it into a new system,[^1] but I _think_ it should just work other than those caveats.

This approach is essentially sidestepping the problem: using flakes means the script can determine when the relevant nixpkgs repository changes, and only rebuild the index when a change is detected. That means we can run this script on a timer, and it'll only perform the rebuild if it actually needs to.[^2]

[^1]: I'm intending to make my configurations and modules easier for someone else to use, but that's a future project...
[^2]: Another future enhancement I've just thought of is triggering the script more intelligently rather than on a timer. Doing it based on when `/etc/nix/registry.json` changes should be feasible, for example. Also a future project!
