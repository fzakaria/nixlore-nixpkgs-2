From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 05 Apr 2023 10:07:57 +0000
Message-ID: <207646.rc1158308866@nixpkgs.nixlore.dev>
In-Reply-To: <207646.rc1149213704@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.rc1149213704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1158308866
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscode-remote-ssh.nix b/nixos/tests/vscode-remote-ssh.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
> +
> +  # The commit hash for stable VS Code in Nixpkgs
> +  rev = "ee2b180d582a7f601fa6ecfdad8d9fd269ab1884";
> +  shortRev = builtins.substring 0 8 rev;
> +
> +  vscode-server = pkgs.srcOnly {

This test includes the VS Code server package because on a normal machine the Remote SSH extension would download it but our tests run without networking so we need to download it and install it ourselves as part of the test.

I've added this as a comment as well
