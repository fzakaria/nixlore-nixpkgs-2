From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Fri, 10 Feb 2023 00:47:07 +0000
Message-ID: <215450.c1425025598@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1425025598
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I am running `NixOS 22.11.2345.af96094e9b8 (Raccoon) x86_64` with no other OS on my system. I also have the unstable channel enabled for a few packages, but playwright is on stable so not relevant I think.
2. This is what I believe I have misunderstood. Thank you. The CLI tool is a Python CLI script. (not a separate compiled binary.)
3. Yes, I understand that. However, I am installing `playwright` in `/etc/nixos/configuration.nix`, and there isn't any information about how to install the `browser bundle` separately that I can see. I have installed it at the user level `users.users.<myuser>.packages = with pkgs; [ playwright ];`, should it be at the system level?
```
PLAYWRIGHT_BROWSERS_PATH=$(nix build --print-out-paths --no-link nixpkgs#playwright.browsers) nix run nixpkgs#playwright -- open nixos.org
```
Thank you very much for the script, it worked beautifully. This is advanced magic that I need to learn!

Finally, my main and last question is this, how can I setup my `configuration.nix` to have all this install on the system for easy reuse? Or is this script the only way available for now to run `playwright` directly.

Thank you very much for your help. :grinning:

Maybe we need a `playwright` page on https://nixos.wiki/
I'll see if I can draft up something...
