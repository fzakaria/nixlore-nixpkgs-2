From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Mon, 01 Feb 2021 19:52:27 +0000
Message-ID: <110822.rc568097185@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r568097185
X-GitHub-Login: tashian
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

Hey y'all, I just checked in with the team and discovered an edge case around the systemd unit.

We're [adding support for hardware security modules (HSMs) to `step-ca` right now](https://github.com/smallstep/certificates/pull/457/files). HSM support uses the PKCS#11 software interface (a standard set of C bindings) to access a hardware vendor's HSM. To use an HSM, `step-ca` will need to link the hardware vendor's PKCS#11 library, and who knows what syscalls and things it will need.

Sometimes a vendor's library will directly control the HSM hardware, sometimes it operates via middleware (eg. with a proxy HTTP API on localhost—YubiHSM2 does this).

That said, most users won't need HSM support. So, we may just leave it unsupported by the service unit for now, and implement it later as a set of overrides that allow hardware access.
