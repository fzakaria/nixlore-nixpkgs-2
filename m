From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flexget: make it RFC42 compliant
Date: Sat, 14 Oct 2023 22:39:55 +0000
Message-ID: <208199.c1763199225@nixpkgs.nixlore.dev>
In-Reply-To: <208199@nixpkgs.nixlore.dev>
References: <208199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208199#issuecomment-1763199225
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good stuff! I'd like to help review this and get it merged.

First however, would you consider adding a way to specify secrets out-of-store? Flexget configs tend to contain username and passwords which are best kept out of the nix store.

One way is like `services.transmission.credentialsFile`, which is a path to a file which gets merged with the final config at runtime (`yq` might be the tool for merging), or add the ability to override `settings` entirely with a configPath? This would be useful if one is using `sops-nix` which puts secrets in e.g. `/run/secrets/flexget-config`.
