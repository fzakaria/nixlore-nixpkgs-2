From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-guest-agent: fix start service
Date: Wed, 27 Jan 2021 17:13:01 +0000
Message-ID: <110927.c768435347@nixpkgs.nixlore.dev>
In-Reply-To: <110927@nixpkgs.nixlore.dev>
References: <110927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110927#issuecomment-768435347
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if we could fix this while building qemu itself, not when invoking the `qemu-guest-agent` binary. Using a path inside the nix store can't ever work.

We also might be able to test this in a VM test, by waiting for the systemd unit to have succeeded in starting up.

The test instrumentation sets `services.qemuGuest.enable`, so the unit should be configured in every test VM.
