From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Tue, 12 Sep 2023 18:43:58 +0000
Message-ID: <253548.rc1323428090@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320924465@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320924465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323428090
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,94 @@
> [...]
> +    literalExpression
> +  ;
> +in {
> +  options.services.rimgo = {
> +    enable = mkEnableOption "rimgo";
> +    package = mkPackageOption pkgs "rimgo" {};
> +    settings = mkOption {
> +      type = with types; attrsOf str;

> It should be possible to use the `submodule` type with `freeformType` to make it possible to have free-form settings with a type-checked subset. I'm not familiar with it, but there's a bunch of examples in nixpkgs already.

Yes, that's new to me but it makes sense. So it would be something like 
```suggestion
      type = types.submodule {
      	freeformType = with types; attrsOf str;
      	options = {
      	  PORT = mkOption {
      	    type = with types; port;
      	    default = 3000;
      	  };
      	  ADDRESS = mkOption {
      	  	type = with types; str;
      	  	default = "127.0.0.1";
      	  };
      };
```
Simply moving the PORT and ADDRESS options directly into the settings option.

> I also think, this would make it much easier for the port to be invalid accidentally.

Yes, that's true. We shouldn't do that as it means PORT can be any string, defeating the purpose of the `port` type.

> Furthermore, if anytime in the future something like RFC 151 (port allocator, so no module tries to use the same port) gets implemented, already having port as a separate option makes it much easier to implement i think.

151 was closed in favour of [159](https://github.com/lucasew/rfcs/blob/general-purpose-allocator-module/rfcs/0159-general-purpose-allocator-module.md). Ideally, any port allocator in nixpkgs would be agnostic to service module implementation, letting the module control how the port is used (accessing the port value from the allocator's interface as needed). I think if it were to be implemented in a way similar to the example allocator in 159 we would do something like 
```nix
  config = mkIf cfg.enable {
    config.networking.ports.rimgo = mkDefault {
      enable = true;
      port = 3000; # Assuming 3000 is available
    };
    services.rimgo.settings.PORT = config.networking.ports.rimgo.port;
    # ...
  };
```
The thing is, 159 doesn't really read as an allocator to me, since it doesn't allocate (read: assign) ports and instead validates manually assigned ports and *suggests* a port to assign in case of conflict.
