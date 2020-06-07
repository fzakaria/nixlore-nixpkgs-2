From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Sun, 07 Jun 2020 14:35:21 +0000
Message-ID: <89662.rc436369697@nixpkgs.nixlore.dev>
In-Reply-To: <89662.rc436359421@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.rc436359421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436369697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -45,6 +47,21 @@ in
>          '';
>        };
>  
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool str ]);
> +        default = {};
> +        description = ''
> +          ssmtp configuration. Refer to

@Ma27 I feel like this isn't rendering correctly... Any thoughts?
```
      settings = mkOption {
        type = with types; attrsOf (oneOf [ bool str ]);
        default = {};
        description = ''
          <citerefentry><refentrytitle>ssmtp</refentrytitle><manvolnum>5</manvolnum></citerefentry> configuration. Refer
          to <link xlink:href="https://linux.die.net/man/5/ssmtp.conf"/> for details on supported values.
        '';
        example = literalExample ''
          {
            Debug = true;
            FromLineOverride = false;
          }
        '';
      };
```
![Screenshot_20200607_103333](https://user-images.githubusercontent.com/7755101/83971655-6cb61380-a8aa-11ea-9a4c-a10d50de4d43.png)
