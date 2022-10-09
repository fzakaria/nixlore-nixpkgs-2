From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weechat: 3.3 -> 3.4.1
Date: Sun, 09 Oct 2022 15:36:03 +0000
Message-ID: <157417.c1272567799@nixpkgs.nixlore.dev>
In-Reply-To: <157417@nixpkgs.nixlore.dev>
References: <157417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157417#issuecomment-1272567799
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The errors thrown are very confusing. It complains that `/nix/store/7vl7rzs7vz0pi039nrn3r2hcnjp7r6q2-ruby2.7.5-pygments.rb-2.2.0/lib/ruby/gems/2.7.0/gems/pygments.rb-2.2.0/lib/pygments/mentos.py` does not exist. But it does! Does it need to be an explicit build input? I’ve tried but it doesn’t work. Where is the build process even getting the path from when it’s not an input?

"No such file or directory" errors on executable files are often caused by missing *interpreters*. In this case, `mentos.py` had an unpatched shebang `#!/usr/bin/env`, which doesn't exist in the Nix sandbox. This is fixed by https://github.com/ncfavier/nixpkgs/commit/4ac0d551bd121ea376ac109a395b4790bcf4c1c6.
