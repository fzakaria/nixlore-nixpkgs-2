From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 16:21:44 +0000
Message-ID: <110822.rc564645021@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564645021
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

Other options of concern are:

<dl>
<dt>ProcSubset</dt>
<dd>
From systemd.exec(5) <https://www.freedesktop.org/software/systemd/man/systemd.exec.html>:

<blockquote>this option is useful only in a few, specific cases, and is not suitable for most non-trivial programs.</blockquote>
</dd>
<dt>CapabilityBoundingSet</dt>
<dd>Similar concerns with `SystemCallFilter`.</dd>
<dt>ProtectHostname</dt>
<dd>
From systemd.exec(5) <https://www.freedesktop.org/software/systemd/man/systemd.exec.html>:
<blockquote>Note that when this option is enabled for a service hostname changes no longer propagate from the system into the service, it is hence not suitable for services that need to take notice of system hostname changes dynamically.</blockquote>

I have the feeling this might cause problems in some cases with the ACME API server.
</dd>
<dt>RestrictAddressFamilies</dt>
<dd>I feel slightly uneasy about this one too, but maybe we can keep this one. Either way, I think we should include  `AF_UNIX` in the allowed protocols because of its wide use. Its absence might cause problems in future releases, if not now.</dd>
</dl>

Other minor stuff:

<dl>
<dt>ProtectSystem, ProtectHome, PrivateTmp, RestrictSUIDSGID, RemoveIPC</dt>
<dd>These would be enabled when `DynamicUser` is enabled.</dd>
</dl>
