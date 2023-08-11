From: "MaxDaten" <MaxDaten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Fix working directory in documentation
Date: Fri, 11 Aug 2023 22:23:21 +0000
Message-ID: <248554.c1675467503@nixpkgs.nixlore.dev>
In-Reply-To: <248554@nixpkgs.nixlore.dev>
References: <248554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248554#issuecomment-1675467503
X-GitHub-Login: MaxDaten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found by luck this handy nix-darwin module:

https://github.com/LnL7/nix-darwin/blob/426d38710b656b0a31f8eaae6e0002206a3b96d7/modules/nix/linux-builder.nix#L82

Not sure about the state of this module, maybe still work in progress, but it's configuring `WorkingDirectory = "/var/lib/darwin-builder";`. Without directly using the module I just adopted the WorkingDirectory setting. Also worked for me without any problems. Even without the `acticationScript` & `mkdir -p /var/lib/darwin-builder` although this would probably be the cleaner solution.

Just want to point to it. Thanks for taking care
