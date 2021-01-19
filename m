From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 19 Jan 2021 08:17:24 +0000
Message-ID: <109561.rc559985876@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc559554228@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc559554228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r559985876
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

You're right, with matrix-synapse I'll simply disable tls and let the reverse proxy do it: this is what the [docs](https://github.com/matrix-org/synapse/blob/master/docs/reverse_proxy.md) recommends.

A simple solution could be to add options to specify the paths of the tls keypair and generate the self-signed cert only when tls is enabled but the options are unset. (I don't think there are existing settings in dendrite.yaml because these are passed from the command line)

Instead, the `matrix_key.pem` key is always required. It should only be generated if `global.private_key` or `global.old_private_keys` are unset (see [docs](https://github.com/matrix-org/dendrite/blob/master/docs/serverkeyformat.md)).
