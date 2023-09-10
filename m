From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Sun, 10 Sep 2023 18:19:52 +0000
Message-ID: <123466.c1712904207@nixpkgs.nixlore.dev>
In-Reply-To: <123466@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#issuecomment-1712904207
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's interesting that you're getting this, with your normal system config.
That means _something_ sets `boot.swraid.enable = true;`, in your config. e.g. if I'm evaluating `nixosTests.simple` it doesn't print the warning.

There's only one file in nixpkgs that I can find that would do that, which is `modules/profiles/installation-device.nix`.
