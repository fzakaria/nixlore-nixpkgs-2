From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Sun, 27 Mar 2022 20:21:46 +0000
Message-ID: <164664.c1080011707@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080011707
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the details. Do you have `ocamlbuild` in your path?

Yep! It's also definitely being found in the path, otherwise the call to `ocamlopt.opt` wouldn't happen.

> This used to work (and I fear your fix won’t help). `git bisect` leads to [7e20e90](https://github.com/NixOS/nixpkgs/commit/7e20e9039e7f2c41d478441d0ef453a34c1ec57a). Ping @ulrikstrid.

I have tested my fix and it has solved the problem for me. I do not know much about ocamlbuild / how ocaml interacts with nix, though, so I'm open to better solutions. It seems like @ulrikstrid might have some ideas, unfortunately I am still running into problems with their fix here: https://github.com/Chobbes/nix-quickchick-test/pull/1

The QC devs are open to adding the `-use-ocamlfind` in future versions of QuickChick, for what it's worth, and then we would only have to worry about patching newer versions (giving us a fixed set of old releases that need patching).

Of course if it's just a matter of adding some build inputs to QC instead, that would be great.
