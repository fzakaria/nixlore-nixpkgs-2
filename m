From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubioath-flutter: 6.1.0 -> 6.2.0
Date: Fri, 12 May 2023 07:09:57 +0000
Message-ID: <230674.c1545281465@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674#issuecomment-1545281465
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the suggestions @lukegb. Where can I learn more about the difference between `python3Packages` and `python3.pkgs`?

Ah, sorry, I missed that this was in `helper.nix`. `helper.nix` is called as `python3.pkgs.callPackage`, so it's already in the context of the Python package set, so you can (and should) refer to that as just `pythonRelaxDepsHook`.

`python3Packages` and `python3.pkgs` are usually the same - it can sometimes be more convenient to access the package set through python3.pkgs if you already have python3 in context IMO. Not sure what the recommended best practice is, though.
