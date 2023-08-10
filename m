From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Thu, 10 Aug 2023 12:41:51 +0000
Message-ID: <243390.c1673145098@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1673145098
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's a tradeoff, but derivations should be preferred because:
- They can be built in parallel, whereas Nix evaluation is always serial
- They can be cached individually, whereas Nix evaluation can't currently

Imo evaluation should only be used when the result is needed at evaluation time, out of necessity, which is not the case for generated configuration files.

> If you have no network access, and the serializer is GC-ed (build-time dependency only), you are doomed to keep your current settings forever. This can be catastrophic when the module itself is essential for the network access, like VPN services.

That's a good point, I haven't thought of that. This could be mitigated though:
- You can always update configuration files in other ways, e.g. using `environment.etc` directly, or even without rebuilding by editing `/etc` directly. And if the config file is just used in a systemd service you could override the services `ExecStart`.
  - Ideally the configuration file should always also be exposed as an option, so that you could forcibly override it directly
- We could make sure that all formats have the generation tooling as a runtime dependency somehow (`lib.addContextFrom`? Though that's hacky..)
