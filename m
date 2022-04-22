From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration assertions
Date: Fri, 22 Apr 2022 16:33:57 +0000
Message-ID: <169820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169820
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking for a way to implement assertions for `nixos-rebuild switch`, that is, something that will allow me to test a condition at activation time and, if it is not satisfied, print an error and cancel activation entirely.

My current approach is to write a custom activation script, however, as far as I can tell, errors from activation snippets are ignored (only a message is printed). I can also do `exit 1`, but, while it will terminate the activation script (i.e. no more snippets will be executed), all other steps (e.g. restarting units) will still happen.

I was actually surprised by the facts that an error in an activation script does not cancel the activation, I would actually expect everything to fail in this case. However, I am not sure that changing this behaviour at this point is reasonable. But what about having something like an `$out/assertions` script that `switch-to-configuration.pl` will execute at the very beginning and cancel everything if it fails?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169820
