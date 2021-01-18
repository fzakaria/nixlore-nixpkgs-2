From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 18 Jan 2021 13:06:57 +0000
Message-ID: <109561.rc559554228@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r559554228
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

I guess this generates a self-signed cert for the homeserver, don't they [have to be signed](https://github.com/matrix-org/synapse/blob/master/docs/MSC1711_certificates_FAQ.md) by a CA to federate?
If so, there's should probably be an option to provide one, or maybe use ACME.
