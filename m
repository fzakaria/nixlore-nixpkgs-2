From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 10 May 2021 16:57:04 +0000
Message-ID: <104457.rc629521762@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc625241609@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc625241609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r629521762
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,557 @@
> [...]
> +            };
> +          };
> +        };
> +        options.coderepo = mkOption {
> +          default = {};
> +          description = "code repositories";
> +          type = types.attrsOf (types.submodule {
> +            freeformType = types.either (types.attrsOf iniAtom) iniAtom;

Here's an example:
```
services.public-inbox = {
  settings.coderepo = { # first types.attrsOf
    sourcephile-nix = { # second types.attrsOf
      dir = "/var/lib/gitolite/repositories/sourcephile-nix.git";
      cgitUrl = "https://code.sourcephile.fr/sourcephile-nix.git";
    };
  };
};
```
Generating:
```
[coderepo "sourcephile-nix"]
        cgitUrl = https://code.sourcephile.fr/sourcephile-nix.git
        dir = /var/lib/gitolite/repositories/sourcephile-nix.git
```
Since they're is no `[coderepo]` section, I've removed the useless `iniAtom` in the second branch of `types.either`.
