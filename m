From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 16:57:24 +0000
Message-ID: <210469.rc1069696140@nixpkgs.nixlore.dev>
In-Reply-To: <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069696140
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,90 @@
> [...]
> +            optionalString (cfg.audioSink != null) ("--gstout-audiosink=${utils.escapeSystemdExecArg cfg.audioSink} ") +
> +            optionalString (cfg.friendlyName != null) ("--friendly-name=${utils.escapeSystemdExecArg cfg.friendlyName} ") +
> +            optionalString (cfg.initialVolume != 0) ("--initial-volume=${toString cfg.initialVolume} ") +
> +            optionalString (cfg.port != null) ("--port=${toString cfg.port} ") +
> +            optionalString (cfg.uuid != null) ("--uuid=${utils.escapeSystemdExecArg cfg.uuid} ");
> +          Restart = "always";
> +          RuntimeDirectory = "gmediarender";
> +          Environment = "XDG_CACHE_HOME=%t/gmediarender";

this could use the `environment` attrset one level up as the more idiomatic way to set variables.
