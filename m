From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 00:22:07 +0000
Message-ID: <109561.rc561423109@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559554228@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559554228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r561423109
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

@rnhmjoj I addressed the http/https on a local branch that I have yet to push. Now I'm leaning towards remove the https option due to the following:

@pacien I personally will also be using it with a reverse proxy. That being said, maybe we just remove the https option and the user can enable it manually via cfg.settings if they want? There's not a precedent for setting up nginx as part of a module, so I assume it's ok to just document how to do it?
