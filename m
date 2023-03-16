From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:46:19 +0000
Message-ID: <221109.rc1138192468@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138192468
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
> @@ -1,4 +1,4 @@
> -import ./make-test-python.nix ({ pkgs, ... }:
> +import ./make-test-python.nix ({ pkgs, evalSystemConfiguration, ... }:

in `make-test-python.nix`: `evalSystemConfiguration` this is not becoming a staple.

In general; explicit passing:

- pro: we know which tests evaluate a system config yet again
- con: it's a verbose calling convention and by making nixoslib extend lib, we could clean the iface and make it part of the global context.


eternal truth: global context is bad for the learning curve.
