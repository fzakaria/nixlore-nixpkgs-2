From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 08:34:25 +0000
Message-ID: <110822.rc565905557@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565905557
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

@midchildan
> Regarding my second point, we could alternatively create a freeform module to directly configure `ca.json` instead. This would be a huge win for NixOS because it would make the step-ca configuration truly declarative and rollback-able. But unfortunately, configuring `ca.json` directly seems to be less documented than creating the configuration interactively with `step ca init` and is likely to cause confusion.

https://gist.github.com/mohe2015/9ac9529db54c3f2123cf06e5d424887d is a sample file with quickly added provisioners from the help-page (don't worry I won't use it :D).
To me it seems like this would not be easily feasible but I don't know how we could make this configurable properly otherwise. (btw. it seems like name and type combined need to be unique so you can create two provisioners with the same name but different type @tashian can you confirm this?).
An option would probably be to have something like this:
```nix
[
 {
  name = "acme"; # required
  type = "ACME";  # required
 }
 {
  name = "max@smallstep.com";
  type = "JWK";
  ssh = null;
  create = null;
 }
]
```
which will create the following commands at startup:
```bash
# TODO remove all that are in
step ca provisioner list
# but not in the nix config
step ca provisioner remove ${name} --type ${type}

# TODO check that it does not exist yet in
step ca provisioner list
# if it doesn't:
step ca provsioner add ${name} --type ${type} --ca-config=${caConfig} --{key} {optionalString (value != null) value} ...

# so in this case (without the checks)
step ca provisioner add acme --type ACME
step ca provisioner add max@smallstep.com --ca-config ca.json --ssh --create
```

@tashian is it possible to create a CA without any provisioners?
