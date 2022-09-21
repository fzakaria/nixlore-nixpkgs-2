From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 06:42:44 +0000
Message-ID: <192041.c1253273835@nixpkgs.nixlore.dev>
In-Reply-To: <192041@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#issuecomment-1253273835
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After scanning through the maintainer script I have found this: https://github.com/NixOS/nixpkgs/commit/1efc042d92c0f20be6261be73e462789596fff09

Apparently an auto-commit mechanism is already built in the maintainer script... which is surprising because I found no documentation for it at all. :P Since most of the messages are redirected and not displayed anyways, I have removed them altogether and instead used stdout exclusively for dumping the JSON for the maintainer script to pick up from.

So now simply doing a `nix-shell ./maintainers/scripts/update.nix --argstr package optifinePackages.optifine-latest --argstr commit true` will not only update the versions, but also write the commit message and actually commit it!
