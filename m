From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskell.packages.ghcjs.diagrams-lib fails to build on OSX
Date: Thu, 30 Jul 2020 22:35:25 +0000
Message-ID: <93446.c666750002@nixpkgs.nixlore.dev>
In-Reply-To: <93446@nixpkgs.nixlore.dev>
References: <93446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93446#issuecomment-666750002
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why diagrams-lib would need fsnotify. I don't think there's any way to make fsnotify work properly in ghcjs.

https://github.com/NixOS/nixpkgs/blob/4e8f32012384ff45db26f8402fb398d700829eb5/pkgs/development/haskell-modules/configuration-nix.nix#L481 probably should be `hinotify = if pkgs.stdenv.hostPlatform.isDarwin then self.hfsevents else super.hinotify;`

Also: you might want https://github.com/ghcjs/diagrams-ghcjs instead.
