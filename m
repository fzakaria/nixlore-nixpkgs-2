From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty list leads to non-existent CapabilityBoundingSet
Date: Sun, 25 Apr 2021 20:46:34 +0000
Message-ID: <120617.c826387491@nixpkgs.nixlore.dev>
In-Reply-To: <120617@nixpkgs.nixlore.dev>
References: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-826387491
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't fully understand where and why this is happening.

`serviceConfig` is an option of type `types.addCheck (types.attrsOf unitOption) checkService`. Thus, every value is of type `unitOption`. https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/nixos/modules/system/boot/systemd-unit-options.nix#L18-L28

As far as I can tell, the generator passes the whole thing to [`attrsToSection`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-lib.nix#L111-L117) (which is so hard to read that I'll probably PR my rewrite).


Now, if I write `serviceConfig = {CapabilityBoundingSet = [];};`, it should pass that set unmodified to `attrsToSection`, which should produce `CapabilityBoundingSet = "";`, what we want.
