From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Wed, 27 Sep 2023 20:50:58 +0000
Message-ID: <237425.c1738059902@nixpkgs.nixlore.dev>
In-Reply-To: <237425@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#issuecomment-1738059902
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a first step to simplify the configuration of neovim. Right now we have several mechanisms to configure: override, wrapNeovim, makeNeovimConfig the latter being introduced by me but never documented as it didn't feel right. With the finalAttrs pattern we finally have self-documented parameters: launch a `nix repl` and explore neovim attributes, you can change them via `overrideAttrs` and they will automatically be taken into account. And we can get rid of makeNeovimConfig: we can expose everything in the wrapper derivation: user customRc, the generatedRc etc. No need to find back the correct setting in the override call to adjust something down the line. 
This is the first commit to put in place the finalAttrs arch but there will be a follow up.
