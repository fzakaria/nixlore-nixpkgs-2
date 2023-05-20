From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: mark end-of-life
Date: Sat, 20 May 2023 15:06:27 +0000
Message-ID: <232521.c1555931836@nixpkgs.nixlore.dev>
In-Reply-To: <232521@nixpkgs.nixlore.dev>
References: <232521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232521#issuecomment-1555931836
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey user, if you came here looking for what packages have brought you to the insecure side of the force, it's either:

- sublime4
- you have the latest elixir, but the minimum OTP is set to 23, and now you need to upgrade it to erlang 24+
- powershell
- kotatogram
- ruby (interpreter) older than 3.0
- ruby's openssl gem
- older php than 8.1
- appflowy
- aws-workspace
- common-lisp ssl and async-ssl
- intel's ipp-crypto and linux-sgx
- viber (instant-messenger)
- runescape-launcher
- azure-static-sites-client
- home-assistant-chip-core

(I may be wrong on a few)

You can try:

```bash
NIXPKGS_ALLOW_INSECURE=1 nix why-depends --impure \
  ".#nixosConfigurations.$youroutputname.config.system.build.toplevel" \
  ".#nixosConfigurations.$youroutputname.pkgs.openssl_1_1"
```

Or just mark this package insecure and pray :pray:
