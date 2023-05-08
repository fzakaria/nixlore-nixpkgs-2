From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.0 -> 2.4.1
Date: Mon, 08 May 2023 07:20:51 +0000
Message-ID: <229168.c1537879353@nixpkgs.nixlore.dev>
In-Reply-To: <229168@nixpkgs.nixlore.dev>
References: <229168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229168#issuecomment-1537879353
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I gather from the logs is this:

1. `nixos/tests/sway` ([log](https://hydra.nixos.org/build/218931684/nixlog/2)) times out hinting at a configuration or installation issue regarding pinentry.

2. `nixos/tests/gnupg.nix` ([log](https://hydra.nixos.org/build/218897070)) fails due to: `gpg: agent_genkey failed: No pinentry`.

At this point I'm uncertain what the underlying cause is, i.e. is pinentry not installed for some reason or is the gpg-agent misconfigured and it does not find any pinentry binaries.

How can the test environment be inspected for debugging?

* It would be helpful to see the output of `gpgconf --check-programs`
* and the `gpg.conf` and `gpg-agent.conf` files used when running the tests
