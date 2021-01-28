From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 01:33:11 +0000
Message-ID: <110822.rc565759817@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565759817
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

Thanks @aanderse, in that case we will host it [here, in the smallstep/certificates repo](https://github.com/smallstep/certificates/blob/82f82d438c50c7a7107f92a3d63b3717d7e219c9/systemd/step-ca.service) (PR is still pending review).

We've incorporated a lot of the changes from [@mohe2015's PR on our docs repo](https://github.com/smallstep/docs/pull/30). It would be nice to use a dynamic user, but it's not obvious to me how to migrate to this (see [my comment on the PR](https://github.com/smallstep/docs/pull/30#issuecomment-768660909)).

Let me know if there's anything else I can do to help! 🤓
