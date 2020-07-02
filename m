From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Thu, 02 Jul 2020 19:36:32 +0000
Message-ID: <92078.c653186831@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653186831
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As propagating `python.pkgs.numpy` will also introduce the python38 interpreter into the user's environment which is strange

Must admit, I did not know about this:
```
# nix-shell -p python37 -p python38Packages.numpy --pure --run "python3 --version"
Python 3.7.6
# nix-shell -p python38Packages.numpy --pure --run "python3 --version"
Python 3.8.2
# nix-shell -p python37Packages.numpy --pure --run "python3 --version"
Python 3.7.6
# nix-shell -p python37Packages.pytest --pure --run "python3 --version"
Python 3.7.6
```

I still don't see how this is a problem of this specific expression. If you change it, you might as well change it everywhere in pkgs/development/python-modules.
