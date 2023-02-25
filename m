From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 25 Feb 2023 13:47:33 +0000
Message-ID: <216245.rc1117927458@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1117927458
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,48 @@
> [...]
> +{
> +  options = {
> +    services.linux-enable-ir-emitter = {
> +      enable = mkEnableOption (mdDoc "Linux Enable IR Emitter");
> +
> +      package = mkPackageOptionMD pkgs "linux-enable-ir-emitter" {} // {
> +        description = mdDoc ''
> +          Package to use for the Linux Enable IR Emitter service.

```suggestion
          Package to use for the Linux Enable IR Emitter service. Designed to be used with the Howdy facial authentication. After enabling the service, configure the emitter with `sudo linux-enable-ir-emitter configure`
```

Without the IR emitter, the howdy service required a bright room to work. I'm tempted to suggest we enable it with howdy, but I can see both sides.

This service requires a manual configuration, so we should let people know.
