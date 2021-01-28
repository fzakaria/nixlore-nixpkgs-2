From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 15:37:03 +0000
Message-ID: <110822.rc566189876@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r566189876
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

This is somewhat off topic, and if there's a better place for it please let me know...

Since we are talking about immutability and declarative configuration, I'd love to learn more about how NixOS handles TLS certificate renewal in various services.

`step-ca` by default issues short-lived (24 hour) leaf certificates. Depending on the threat model, some CAs might issue certs that only last for five minutes, or less if possible. Not only are they more secure (less attack surface area), they also forces the user to do what's needed to automate renewal. (And [we've spent some time making this easier for people who use systemd](https://smallstep.com/docs/step-ca/certificate-authority-server-production#automated-renewal))

I've spent the last year getting these 24 hour certs to play well with all kinds of services. Usually the service needs to be reloaded or sent a `HUP` signal when the certificate is updated, but it depends. Every service is a little different. Just yesterday I posted a bug in Keycloak because their Docker container will not reload its certificate files when you restart it. They closed the bug because "containers are immutable". But, that only makes sense if you think certificates and keys are immutable "configuration". They really aren't, they are an annoying edge case.

So, it's a real challenge for us and it relates to this question of "how often does config change", not for the CA but for any service that uses TLS certs.
