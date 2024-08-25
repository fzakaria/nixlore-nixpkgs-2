From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sun, 25 Aug 2024 20:35:55 +0000
Message-ID: <254405.c2308985294@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-2308985294
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW personally I was very surprised that `nix run nixpkgs#hello` didn't give me the latest version of `hello` on my system. I do not think this is the greatest default and it's also very different from pre-flakes world.  

Namely I could do `nix-channel --update;  nix-shell -p mypackage` before adding it to my nixos config to try out if I liked the new version.

`nix shell nixpkgs#mypackage` does not do the same anymore.   It always gets an old version.


For that reason I would also prefer setting `setFlakeRegistry` to `false` by default.
