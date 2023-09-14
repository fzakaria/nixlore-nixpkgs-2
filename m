From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:21:17 +0000
Message-ID: <255086.rc1325943672@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325911315@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325911315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325943672
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -6,6 +6,34 @@
> [...]
> +  packagesByPrio = types.coercedTo
> +    (types.listOf types.packageByPrio)
> +    pkgsToAttrs
> +    (types.attrsOf (types.submodule ( { lib, ... }: {
> +      options = {
> +        enable = lib.mkEnableOption "the package";
> +        package = lib.mkOption {
> +          type = types.packageByPrio;

Oh, that makes me think that outputs should be an explicit option in of itself, maybe let's  have both syntaxes for packages like this:

```nix
environment.systemPackages = {
  inherit (pkgs) hello;
  # The above gets coerced to the below
  hello = {
    enable = true;
    package = pkgs.hello;
    outputs.out = true;
  };
```

Where the `outputs` default to something derived from https://github.com/NixOS/nixpkgs/blob/3eab452b7a9e4068b6ff7cbd10f1b96dea4fa962/pkgs/build-support/buildenv/default.nix#L64-L67

Then one can change the outputs that get installed by setting e.g. `environment.systemPackages.hello.outputs.bin = true`
