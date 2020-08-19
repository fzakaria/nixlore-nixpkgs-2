From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-curses doesn't provide `pinentry-curses` in PATH, when installed with nix-env
Date: Wed, 19 Aug 2020 17:42:29 +0000
Message-ID: <95777.c676566885@nixpkgs.nixlore.dev>
In-Reply-To: <95777@nixpkgs.nixlore.dev>
References: <95777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95777#issuecomment-676566885
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from the way we use multiple outputs with pinentry. It's not a great situation IMO, but probably easier to just manually install the outputs here.

You can try adding `meta.outputsToInstall = [ "out" ] ++ enabledFlavors` to the derivation. If that fixes the issue, you open a PR.
