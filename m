From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 11:39:20 +0000
Message-ID: <110822.rc566026648@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r566026648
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

@aanderse Yeah that was one of the reasons I didn't like my idea that much but I forgot to mention that. I don't know of another way of doing this though.

Edit: @tashian is it possible to "disable" provisioners or do you have another idea?

My second approach would be to fully generate the https://gist.github.com/mohe2015/9ac9529db54c3f2123cf06e5d424887d on the nix side because technically speaking it's probably no state but configuration. But this would introduce the problem that you would need to manually generate the certificates etc. and put the paths to them in the config file.
