From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 01:58:14 +0000
Message-ID: <110822.rc565768111@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565768111
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +        LockPersonality = "true";
> +        RestrictRealtime = "true";
> +        RestrictSUIDSGID= "true";
> +        RemoveIPC = "true";
> +        SystemCallFilter = "~@clock @debug @module @mount @raw-io @reboot @swap @privileged @resources @cpu-emulation @obsolete"; # maybe whitelist
> +        SystemCallArchitectures = "native";
> +        MemoryDenyWriteExecute = "true";
> +	      DynamicUser = true;

I'd prefer we don't consume the upstream service unit directly for the following reasons:

- Creating service units through the `systemd` module would allow users to override individual settings. Directly consuming the upstream service unit would disallow this.
- This PR currently uses `systemd.services.step-ca.script` to generate the step-ca configuration on initial run. As a consequence, we'll have to make intrusive changes to the upstream service unit through patching. 

Regarding my second point, we could alternatively create a freeform module to directly configure `ca.json` instead. This would be a huge win for NixOS because it would make the step-ca configuration truly declarative and rollback-able. But unfortunately, configuring `ca.json` directly seems to be less documented than creating the configuration interactively with `step ca init` and is likely to cause confusion.
