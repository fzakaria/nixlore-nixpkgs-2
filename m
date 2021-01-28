From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 12:01:25 +0000
Message-ID: <110822.rc566039456@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r566039456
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

After reading a brief introduction to this software it seems the intention is to manage configuration of the application through the `step` to.

NixOS, and `systemd` to a certain extent, generally treat configuration as declarative and immutable (the evidence that `systemd` sees things this way is with `ConfigurationDirectory` enforcing `root` ownership of everything in `/etc`).

**Sometimes** there just isn't much room for mixing declarative configuration with application controlled configuration in NixOS. The module author needs to think carefully whether the sysadmin using a module has net benefit from a declarative configuration given the additional knowledge and complexity it could add to working with the application.

If working with the application becomes sufficiently complex from introducing declarative configuration then it seems like treating configuration as application state (as far as NixOS is concerned) is likely a better solution.

While uninformed of this specific software I hope my thoughts provide some value.
