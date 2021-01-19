From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 19 Jan 2021 09:09:46 +0000
Message-ID: <109561.rc560018750@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559554228@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559554228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r560018750
X-GitHub-Login: rnhmjoj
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

> Should we not enable https by default and gate that behind specifying the https port? Or should I make enabling https a separate option?

Oh right, there's also this: It's not clear to me what these options are doing. Are both http and https enabled by default? How do you disable one listener?

> Also, given that old_private_keys can be converted to private_keys, is it worth adding that option? I know the RFC stressed not adding too many.

Uhm, if you like I think it could be done without defining a new option: 
1. make `private_key` a `types.nullOr types.path` and set it to `null` by default. 
2. set `settings.old_private_keys = lib.mkDefault null` in the `config` section
3. put a gate like this
```
lib.optionalString  (cfg.settings.old_private_keys == null && cfg.settings.private_key == null)
  "--private-key matrix_key.pem"
```

Anyway, this is certainly subjective, but I don't think ~8 options are too many: compare this to the 66 options of matrix-synapse module...
