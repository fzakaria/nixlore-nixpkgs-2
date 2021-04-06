From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Tue, 06 Apr 2021 18:12:47 +0000
Message-ID: <110863.c814333151@nixpkgs.nixlore.dev>
In-Reply-To: <110863@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#issuecomment-814333151
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authentication with Mosquitto broke (`Connection refused: not authorized`) in the `nixosTests.home-assistant` due to this upgrade. This is our setup:

https://github.com/NixOS/nixpkgs/blob/a05293a93c8498ee3b2e72afc91cbfbd04547918/nixos/tests/home-assistant.nix#L15-L23

The credentials are being reused for `home-assistant` and `mosquitto_sub`:

https://github.com/NixOS/nixpkgs/blob/a05293a93c8498ee3b2e72afc91cbfbd04547918/nixos/tests/home-assistant.nix#L38-L42

https://github.com/NixOS/nixpkgs/blob/a05293a93c8498ee3b2e72afc91cbfbd04547918/nixos/tests/home-assistant.nix#L79-L86

Looking for advice.
