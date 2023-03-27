From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Mon, 27 Mar 2023 12:04:36 +0000
Message-ID: <207646.rc1149213704@nixpkgs.nixlore.dev>
In-Reply-To: <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1149213704
X-GitHub-Login: superherointj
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

```suggestion
  vscode-server = pkgs.srcOnly {
```
I'm trying to understand what you are doing but I'm failing.
I think you are mixing packages and tests.
Update script changing a test is odd. I'd expect a test to be static.
Also add comments to make obvious what you are doing.
