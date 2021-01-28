From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 15:15:20 +0000
Message-ID: <110822.rc566172461@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r566172461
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

Just following up on some questions here:

> (btw. it seems like name and type combined need to be unique so you can create two provisioners with the same name but different type @tashian can you confirm this?).

The names should be unique, because provisioners can be referenced in the `step` command, using `--provisioner name`.

> @tashian is it possible to create a CA without any provisioners?

Not using `step ca init`—but you could create a `ca.json` with an empty `provisioners` list and the CA will happily start running.

> @tashian Also is it possible to pass an existing intermediate certificate to step ca init or somehow create a CA from existing root and intermediate certificates (so you don't need to send the root key to the server you deploy the CA on)? 

You can import an existing root with `--root` and `--key`.

Alternatively, you could run `step ca init` to set up the directory structure, then bring  your own certs and key. Easiest way to do this is to create a CA independently using `step certificate create` ([see this doc](https://smallstep.com/docs/step-cli/basic-crypto-operations#run-an-offline-x509-certificate-authority)), then copy the root cert, intermediate cert, and intermediate key in the default locations in `$STEPPATH`, and they will be used by `step-ca`.

> Also is it possible to set different root and intermediate passwords?

Not with `step ca init` directly. We suggest people run `step crypto change-pass $STEPPATH/secrets/intermediate_ca_key` to change the intermediate key password after bootstrapping their PKI.

> Edit: @tashian is it possible to "disable" provisioners or do you have another idea?

There's no config option for disabling a provisioner.

> Is there any provisioner that can't really be created declaratively because of some network interactions etc.? 

Well, generally speaking, once you have the CA up and running, most people won't have to change the config very often. The `step` commands for managing provisioners exist for ease-of-use and automation around the initial setup, not for everyday use.

However, when you're first setting things up, it can be helpful to make changes to the config quickly while you test it out. For example, configuring the OIDC provisioner can be tricky and it's not always going to just work on the first try. But, you can always create a CA in your home directory (that's the default location) and test there.

I would think in this regard step-ca is similar to most other servers. You aren't going into the config all the time to change it.
