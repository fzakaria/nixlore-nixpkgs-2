From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thinkfan: rewrite for 1.2 update
Date: Sat, 06 Feb 2021 07:50:44 +0000
Message-ID: <111624.c774420169@nixpkgs.nixlore.dev>
In-Reply-To: <111624@nixpkgs.nixlore.dev>
References: <111624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111624#issuecomment-774420169
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe just add to the documentation of the settings option an example, and what it corresponds to in upstream documentation?

If you mean `settings` literally, then the syntax is identical to upstream: the Nix value is converted to YAML 1:1. Otherwise, yes, I could write an example for `thinkfan.sensors`.

> Adding an option per type would be confusing in the option search.

I was thinking about using the current freeform module and adding an assertion like `assert oneOf ["tpacpi" "hwmon" ...]`. The problem is that this would fail when the module contains `name = "coretemp"` or some other attribute.
