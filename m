From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Operation not permitted` from prometheus.exporters.smartctl
Date: Mon, 06 Jun 2022 11:43:22 +0000
Message-ID: <176524.c1147358938@nixpkgs.nixlore.dev>
In-Reply-To: <176524@nixpkgs.nixlore.dev>
References: <176524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176524#issuecomment-1147358938
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if [the wiki][1] is up to date, but 100 seems to be the default, 1000 is the default for defaults.
It might be more future-proof to change
https://github.com/NixOS/nixpkgs/blob/d9794b04bffb468b886c553557489977ae5f4c65/nixos/modules/services/monitoring/prometheus/exporters.nix#L193
to `mkDefault [ "" ]`, but it's probably more disruptive for the other modules. Overriding with 50 seems to be the smarter option.

[1]: https://nixos.wiki/wiki/NixOS:Properties

I could assemble a PR, seems like a very small fix
