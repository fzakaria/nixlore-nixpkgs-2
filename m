From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 02:53:49 +0000
Message-ID: <110822.rc565785782@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565785782
X-GitHub-Login: aanderse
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

> Creating service units through the systemd module would allow users to override individual settings. Directly consuming the upstream service unit would disallow this.

This is incorrect. NixOS and `systemd` both allow you to override any part of upstream units. `systemd` documentation goes over in extensive detail how this is accomplished and has specific folders for both distro and sysadmin modifications to apply to any unit file. NixOS, of course, makes this even easier.

> This PR currently uses systemd.services.step-ca.script to generate the step-ca configuration on initial run. As a consequence, we'll have to make intrusive changes to the upstream service unit through patching.

Also incorrect... No patching required. A distro can take what they want and with trivial effort replace any other parts. In NixOS this is even easier than other distros.
