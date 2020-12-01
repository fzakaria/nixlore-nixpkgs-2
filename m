From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Editable install with poetry
Date: Tue, 01 Dec 2020 16:28:51 +0000
Message-ID: <105593.c736663846@nixpkgs.nixlore.dev>
In-Reply-To: <105593@nixpkgs.nixlore.dev>
References: <105593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105593#issuecomment-736663846
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's something that is driving me a bit crazy is that pip can't do editable install from a poetry project (with a pyproject.toml) as shown in python-poetry/poetry#34 (and concerns me at nix-community/poetry2nix#159).

PEP 517/518 do not consider editable installs. 

To be honest, I really see no value in editable installs. It is often trivial to be able to work with your source tree without an editable installation. I often symlink the trees I need into a folder and put that folder on PYTHONPATH. Another option, especially useful when you need extension modules, is to put the result/out link on your PYTHONPATH. Then you just need to do a nix-build, but won't need to reload your environment. Heck, using inotify you could automate that even (could actually be an interesting hook, though I think I recall a Nix-based tool for that purpose).

Anyway, I can't help you with poetry2nix, you better ask @adisbladis about that.
