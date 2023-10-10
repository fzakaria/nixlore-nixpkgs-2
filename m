From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 16:22:59 +0000
Message-ID: <255547.rc1352868241@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1352827496@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1352827496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1352868241
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -6,6 +6,92 @@
> [...]
> +
> +            Escaping rules for spaces and square brackets are automatically applied.
> +
> +            {option}`settings` are automatically added as {option}`args`. It's recommended to use the {option}`settings` option whenever possible so that arguments can be overridden.
> +          '';
> +        };
> +        settings = mkOption {
> +          type = with types; attrsOf (nullOr (oneOf [ bool str int path package ]));

I'm not intimately familiar with these types, but the use case is to coerce derivations to store paths. For example:

```nix
{
  security.pam.services.sudo.rules.auth = {
    rssh = {
      # ...
      settings.authorized_keys_command = pkgs.writeShellScript "print_user_authorized_keys" ''
        cat "/etc/ssh/authorized_keys.d/$(whoami)"
      '';
    };
  };
}
```
