From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Sun, 15 Jan 2023 02:22:05 +0000
Message-ID: <210663.c1383029674@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-1383029674
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already happens when your config is a flake, but it depends on capabilities locked behind the `nix-command` experimental feature flag. Until those capabilities are taken from behind that flag, we can't (or at least shouldn't) do this by default.

Perhaps we could add a flag to use the new CLI even for non-flake configs, though? The flag would cause a failure unless you have the experimental features enabled, but would allow those using non-flake configs to get the new status display.

I'm not enthusiastic about nixos-rebuild getting more distinct code paths, though.
