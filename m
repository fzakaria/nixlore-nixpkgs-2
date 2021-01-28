From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 12:15:02 +0000
Message-ID: <110822.rc566047405@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r566047405
X-GitHub-Login: mohe2015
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

The problem with doing it declaratively is that you can't add any provisioners imperatively so if this is a common usage we really shouldn't do that. @tashian I would like to know what you think about this? Are there common uses where you need to add/remove provisioners pretty quickly. In NixOS it's possible to edit the configuration and redeploy quickly too but it's not imperative and more a manual approach. So you *usually* don't write a script to do this. Although general usage patterns on NixOS are likely quite different to other distributions so it may be fine here even if it wouldn't be for other distributions.
Is there any provisioner that can't really be created declaratively because of some network interactions etc.? (Azure did something strange as the step-ca service failed to started when I added it with wrong configuration)
