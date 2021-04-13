From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Tue, 13 Apr 2021 09:08:22 +0000
Message-ID: <119029.c818579606@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-818579606
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW it's segfaulting for me too, on nixpkgs f5e8bdd with nextcloud-client installed in environment.systemPackages, though I don't have the first line your logs show and I directly get a segfault. Haven't had the time to investigate yet though, but I don't think this should be closed yet. Maybe it's related to not using KDE as a DE?

Edit: and I just tried building the version from a73020b2a15 and `./result/bin/nextcloud`, still get a segfault. And `nix-shell -I nixpkgs=. -p nextcloud-client --pure --run nextcloud` does give me the exact same result with the line about  XDG_RUNTIME_DIR not being set.
