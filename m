From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 21:47:33 +0000
Message-ID: <107342.c749214421@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-749214421
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still have very mixed feelings about this, since this crams everything into one single unit running in a specific execution environment and also makes ordering way less flexible than with separate systemd service units.
> 
> However since I'm not using either the `ensure*` options nor this mechanism, I'm not having a particularly strong opinion on this.

The same as `system.activationScripts`. This option can really promote system configurations which aren't reproducible and work against what NixOS is trying to achieve, so we don't want to give false impressions that this option is rock solid or anything. I feel like I have added adequate warnings to the documentation.
