From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot2: turn `mailboxes`-option into an attr-set
Date: Wed, 10 Jun 2020 17:51:50 +0000
Message-ID: <89486.rc438306087@nixpkgs.nixlore.dev>
In-Reply-To: <89486.patch.e826a6ce03dc@nixpkgs.nixlore.dev>
References: <89486@nixpkgs.nixlore.dev> <89486.patch.e826a6ce03dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89486#discussion_r438306087
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -323,9 +335,24 @@ in
> [...]
>      mailboxes = mkOption {
> -      type = types.listOf (types.submodule mailboxes);
> -      default = [];
> -      example = [ { name = "Spam"; specialUse = "Junk"; auto = "create"; } ];
> +      type = with types; let m = submodule mailboxes; in either (listOf m) (attrsOf m);
> +      default = {};
> +      apply = x:
> +        if isList x then warn "Declaring `services.dovecot2.mailboxes' as list is deprecated!" x

```suggestion
        if isList x then warn "Declaring `services.dovecot2.mailboxes' as a list is deprecated!" x
```
