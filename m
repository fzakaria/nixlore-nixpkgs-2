From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.09 and onwards broke systemd predictable network interface naming
Date: Sun, 02 Jan 2022 09:08:11 +0000
Message-ID: <153134.c1003684958@nixpkgs.nixlore.dev>
In-Reply-To: <153134@nixpkgs.nixlore.dev>
References: <153134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153134#issuecomment-1003684958
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to make this more graceful could have been to add the `NamePolicy/MacAddressPolicy` statements at https://github.com/NixOS/nixpkgs/commit/822918df4cec0ee14a657efb86a08bf7f457e647#diff-344943ac406571508ecc8d0311e237519c34548ffaf4eba83a15758a1ced65a4R59 (only for scripted networking).

Back then, we assumed it was cleaner to have people do that migration once, to the more stable predictable network interface names. It has been documented in the release notes, and with this being active since 20.09, there's not really a way to change it after the fact (and breaking people's setups again backwards to reintroduce the old naming scheme).

nixops-hetzner never did the necessary changes in their custom (and error-prone) config. This should be fixed there - either by seting above `NamePolicy/MacAddressPolicy` values by yourself, or update nixops-hetzner to not use the error-prone `eth0` names.

Closing this one, it's not an nixpkgs issue anymore, but a nixops-hetzner bug.
