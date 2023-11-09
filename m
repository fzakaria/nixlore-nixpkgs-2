From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 02:29:55 +0000
Message-ID: <225513.c1803066863@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1803066863
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to submit a review soon, and I think this is a very interesting case! I must say though I don't think IFD has been allowed in nixpkgs before, so although this has already taken you a while, it might still take longer... Then there's also the matter of how much extra load is this on Hydra?

One more thing about code-generation for now: do you think your `artifactsNix` could instead generate JSONs to be read read with `x: builtins.fromJSON (builtins.readFile x)`? Then you can have a single static .nix expression (=lsp and linting support) accepting an attrset with the name, and the hash, and information about the dependencies
