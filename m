From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 02:29:08 +0000
Message-ID: <109561.rc561495909@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559554228@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559554228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r561495909
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,125 @@
> [...]
> +        Type = "oneshot";
> +        DynamicUser = true;
> +        StateDirectory = cfg.stateDir;
> +        WorkingDirectory = workingDir;
> +        RemainAfterExit = true;
> +      };
> +      script = lib.strings.concatStringsSep " " [
> +        "generate-keys"

So, this is getting a little messy. I just pushed but the derivation currently doesn't work.

These lines: https://github.com/mjlbach/nixpkgs/blob/9b3162789114b2e22fe804932dd37d8e5a01d596/nixos/modules/services/misc/matrix-dendrite.nix#L94-L98

cause errors

```
while evaluating the attribute 'values' at /home/michael/Repositories/nix/nixpkgs/lib/modules.nix:538:9:
while evaluating the attribute 'values' at /home/michael/Repositories/nix/nixpkgs/lib/modules.nix:637:7:
while evaluating anonymous function at /home/michael/Repositories/nix/nixpkgs/lib/modules.nix:524:28, called from /home/michael/Repositories/nix/nixpkgs/lib/modules.nix:524:17:
while evaluating definitions from `/home/michael/Repositories/nix/nixpkgs/nixos/modules/services/misc/matrix-dendrite.nix':
while evaluating 'dischargeProperties' at /home/michael/Repositories/nix/nixpkgs/lib/modules.nix:596:25, called from /home/michael/Repositories/nix/nixpkgs/lib/modules.nix:525:137:
while evaluating the attribute 'value' at /home/michael/Repositories/nix/nixpkgs/lib/types.nix:386:60:
value is a string with context while a list was expected, at /home/michael/Repositories/nix/nixpkgs/nixos/modules/services/misc/matrix-dendrite.nix:89:23
```

Also, how do we create namespaces with the new settings RFC?
