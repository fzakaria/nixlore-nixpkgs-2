From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 15 Feb 2023 04:22:11 +0000
Message-ID: <127902.c1430737968@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1430737968
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to triage the issue and I think I got it:
tnytown/nixpkgs-overlay-tny@03deb1490dd98c93a7eb0939d4a9a0c136a6b159
It seems to be working on macOS 13.2. You can test it with Flakes by running `nix build github:tnytown/nixpkgs-overlay-tny#emacsMacport`, then `open result/Applications/Emacs.app`. I want to try to get this patch into nixpkgs if it works on other machines and if it doesn't cause any runtime regressions with x86_64.
