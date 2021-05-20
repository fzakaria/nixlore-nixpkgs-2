From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.1 -> 21.0.3
Date: Thu, 20 May 2021 19:26:34 +0000
Message-ID: <120325.c845414249@nixpkgs.nixlore.dev>
In-Reply-To: <120325@nixpkgs.nixlore.dev>
References: <120325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120325#issuecomment-845414249
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the commit message to make this more discoverable and to briefly summarize the issues/implications.
I'll merge this into `staging` now (instead of `master` as previously planed) to have some cached builds (simplifies a few tests a bit) and we can still merge #119558 into `master` (I could take care of the resulting merge conflict).

**Edit:** Forgot to mention: Launching Sway also works with the following configuration:
```nix
  system.replaceRuntimeDependencies = [
    ({ original = pkgs.mesa; replacement = (import /srv/nixpkgs-test { }).pkgs.mesa; })
    ({ original = pkgs.mesa.drivers; replacement = (import /srv/nixpkgs-test { }).pkgs.mesa.drivers; })
  ];
  # Or instead of mesa.drivers: hardware.opengl.package = (import /srv/nixpkgs-test { }).pkgs.mesa.drivers;
```
