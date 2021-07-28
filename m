From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 12:11:40 +0000
Message-ID: <116578.rc678241309@nixpkgs.nixlore.dev>
In-Reply-To: <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r678241309
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,151 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Open ports in the firewall for the server.
> +      '';
> +    };
> +
> +    withNpmAndGcc = mkOption {

*Maybe* we replace this option with an `example` (and `description`) in the `package` option?
```
options.services.node-red.package = mkOption {
  default = pkgs.nodePackages.node-red;
  defaultText = "pkgs.nodePackages.node-red";
  type = types.package;
  description = ''
    Node-RED package to use.

    If you wish to give Node-RED access to NPM and GCC at runtime, so Nodes can be downloaded and managed
    via the 'Pallet Manager' you can use the example provided. Note that this will blah blah blah imperativeagainst
    blah blah blah work against the "nix way", etc...
  '';
  example = literalExample ''
    pkgs.nodePackages.node-red.override (oldArgs: {
      nativeBuildInputs = [ pkgs.makeWrapper];
      buildInputs = oldArgs.buildInputs ++ [ pkgs.nodePackages.npm pkgs.gcc ];
      postInstall = ''
        wrapProgram "$out/bin/node-red" --prefix PATH : ${
          pkgs.lib.makeBinPath [ pkgs.nodejs pkgs.gcc ]
        }
      '';
    })
  '';
};
```

Having this as an actual option seems like NixOS is promoting something that NixOS doesn't want to promote, so including a simple example seems more fitting in my humble opinion.
