From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 2.6.3 -> 2.7.1
Date: Wed, 29 Jun 2022 03:39:36 +0000
Message-ID: <176079.c1169499876@nixpkgs.nixlore.dev>
In-Reply-To: <176079@nixpkgs.nixlore.dev>
References: <176079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176079#issuecomment-1169499876
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, webUI was available for at least the last few nixos releases, but no longer works after this PR.  You can verify by entering a shell with a few different nixpkgs release versions of traefik and testing locally.

For example:
```
# Test with the following as examples:
nix shell github:NixOS/nixpkgs/nixos-21.11#traefik      # traefik 2.5.1 webUI = yes
nix shell github:NixOS/nixpkgs/nixos-22.05#traefik      # traefik 2.6.3 webUI = yes
nix shell github:NixOS/nixpkgs/nixos-unstable#traefik   # traefik 2.7.1 webUI = no

# After entering a shell with a traefik version from above, run locally to check for webUI with:
sudo traefik --api.dashboard=true --api.insecure=true

# Test in a browser for the UI:
http://localhost:8080
```
