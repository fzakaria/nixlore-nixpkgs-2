From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix systemd-boot test
Date: Sat, 10 Jun 2023 15:57:18 +0000
Message-ID: <237063.c1585713811@nixpkgs.nixlore.dev>
In-Reply-To: <237063@nixpkgs.nixlore.dev>
References: <237063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237063#issuecomment-1585713811
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @RaitoBezarius is this necessary or is it a bug in the test framework? I don't see where the test disables forwarding of the host store.

With bootloaders (i.e. "full system images"), you get your own /nix/store, I was exploring getting "noNixStore" in those situations for tests that does not require it: https://github.com/NixOS/nixpkgs/pull/227883

It is a fallout of `mountHostNixStore = !useBootLoader;` default.

It's more like a target for further refactor/fixes.
