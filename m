From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 07 Jun 2020 20:42:13 +0000
Message-ID: <89572.rc436399968@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436399968
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> -  '';
> +  settingsSubmodule = let
> +    validConfigTypes = with types; either int (either str (either bool float));
> +  in {
> +    options = {
> +      server = mkOption {
> +        type = with types; attrsOf (nullOr (either validConfigTypes (listOf validConfigTypes)));
> +        default = {

You probably don't want to provide a `default` here because if the user sets any value in `server` the entire `default` will be overwritten... if I recall correctly. Instead you can add the following to the `config` section:
```
config = mkIf cfg.enable {
  services.unbound.server = {
    directory = cfg.stateDir;
    username = cfg.user;
    chroot = cfg.stateDir;
    pidfile = ''""'';
    interface = [ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1");
    access-control = [ "127.0.0.0/24 allow" ];
    auto-trust-anchor-file = if cfg.enableRootTrustAnchcor then rootTrustAnchorFile else null;
  };
}
```

Same applies for other options like `settings`, etc...
