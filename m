From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 16:08:00 +0000
Message-ID: <126785.r684204572@nixpkgs.nixlore.dev>
In-Reply-To: <126785@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#pullrequestreview-684204572
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work! I think this is pretty much good to go... with one minor nag on my side: the `pass` option. I really want to emphasize that a goal of NixOS is to remove **every** password option, so I don't like merging PRs which introduce new ones...

This software seems to have a password file option built right in! That is **great**. We should really encourage that. Of course we don't want to tell our users they **can't** do something insecure, just that they shouldn't - hence only having `passwordFile` allows people to use `pkgs.writeText` and store their password in the nix store if they need to.

I approve this module and want to say you did a great job on it. If you're dead set against removing the `pass` option please state your reasons why and we can discuss.
