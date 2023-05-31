From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 31 May 2023 14:33:57 +0000
Message-ID: <207646.rc1211822241@nixpkgs.nixlore.dev>
In-Reply-To: <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1211822241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscode-remote-ssh.nix b/nixos/tests/vscode-remote-ssh.nix
> @@ -0,0 +1,139 @@
> [...]
> +    serverAddress = "192.168.0.2";
> +    clientAddress = "192.168.0.1";
> +  in {
> +    server = { ... }: {
> +      networking.interfaces.eth1.ipv4.addresses = [ { address = serverAddress; prefixLength = 24; } ];
> +      services.openssh.enable = true;
> +      users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
> +      virtualisation.additionalPaths = [ pkgs.patchelf pkgs.bintools pkgs.stdenv.cc.cc.lib ];

```suggestion
      virtualisation.additionalPaths = with pkgs; [ patchelf bintools stdenv.cc.cc.lib ];
```
