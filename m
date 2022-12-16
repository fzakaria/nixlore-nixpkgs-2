From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a venv environment within a python application with a shell.nix "freezes" the nix environment
Date: Fri, 16 Dec 2022 08:31:34 +0000
Message-ID: <206360.c1354385639@nixpkgs.nixlore.dev>
In-Reply-To: <206360@nixpkgs.nixlore.dev>
References: <206360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206360#issuecomment-1354385639
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the problem is that since you've `pip install`-ed your package, you already have some prebuilt (well pre-packaged) outputs under `./.`, and `buildPythonApplication` seems to pick these rather than the sources.

As a check for that, if you run `pip install .` again after changing the sources, then a subsequent `nix-shell` command will execute the right `example`.

I don't know whether that's a proper issue or just a pitfall to be aware of, but at any rate I'll move that to the `nixpkgs` repo since that's where the python infrastructure is defined, so you'll get more help there.
