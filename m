From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 07:14:56 +0000
Message-ID: <109561.rc574286868@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574286868
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,208 @@
> [...]
> +        StateDirectory = "matrix-dendrite";
> +        WorkingDirectory = workingDir;
> +        ExecReload = "kill -HUP $MAINPID";
> +        Restart = "on-failure";
> +      };
> +      script = lib.concatStringsSep "\n" (
> +        lib.optionals (cfg.registrationSecretFile != null) [
> +          "eval export $(cat ${cfg.registrationSecretFile} | ${pkgs.jq}/bin/jq -aR . )"

In this case `jq` is not really helping because it was intended for escaping a single string literal, not multiple `KEY=VALUE` pairs. Anyway, I think it wasn't a big deal in the first place as it's only a problem if the secret starts with `"` or `'` which is extremely rare and can be manually escaped by the user. I only mentioned it because it looked like the review was stuck around escaping and this ensured that everything is escaped properly for a single string literal.

If you wanna go with the generic secrets file approach, then I would just remove `jq` to make things simpler as `envsubst` already solves most of the problems with `sed`.
