From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 13:11:34 +0000
Message-ID: <162808.rc889529438@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889529438
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +  postfixMap = entries: lib.concatStringsSep "\n" (lib.mapAttrsToList (name: value: "${name} ${value}") entries);
> +  writePostfixMap = name: entries: pkgs.writeText name (postfixMap entries);
> +in
> +{
> +  options.services.schleuder = {
> +    enable = lib.mkEnableOption "Schleuder secure remailer";
> +    lists = lib.mkOption {
> +      description = "Addresses of lists that should be handled by Schleuder.";

```suggestion
      description = "List of list addresses that should be handled by Schleuder.";
```

This is otherwise easily misunderstood.
