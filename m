From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Wed, 27 Jan 2021 18:54:22 +0000
Message-ID: <110822.rc565554805@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565554805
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

Upstream here, checking in! First of all, thank you all for the scrutiny on this file. I've just been locking down our systemd unit file earlier this month, and it's my first foray into writing a unit file. So, your input here is _super_ helpful!

We are happy to maintain a service unit in our documentation.

[Here's the most recent version of our service unit](https://gist.github.com/tashian/ea70829edd568887c6409e28d2f29282) (still pending deployment to our docs website). The PR @mohe2015 just submitted is quite a bit more locked-down, and in some ways I think is a bit _too_ locked down, but I will go through it with an engineer on our end and get that PR merged.
