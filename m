From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:50:57 +0000
Message-ID: <216245.rc2681329702@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681329702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  config = lib.mkMerge [
> +    (lib.mkIf cfg.enable {
> +      environment.systemPackages = [ cfg.package ];
> +      environment.etc."howdy/config.ini".source = settingsType.generate "howdy-config.ini" cfg.settings;
> +      assertions = [
> +        {
> +          assertion = !(builtins.elem "v4l2loopback" config.boot.kernelModules);
> +          message = "Adding 'v4l2loopback' to `boot.kernelModules` causes Howdy to no longer work. Consider adding it to `boot.extraModulePackages` instead.";

Maybe make it clearer a bit:

```suggestion
          message = "Adding 'v4l2loopback' to `boot.kernelModules` causes Howdy to no longer work. Consider adding v4l2loopback to `boot.extraModulePackages` instead.";
```

Otherwise people might understand you mean to add `howdy` to `boot.extraModulePackages`.
