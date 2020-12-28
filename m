From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 20:16:16 +0000
Message-ID: <107798.rc549474482@nixpkgs.nixlore.dev>
In-Reply-To: <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev> <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#discussion_r549474482
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -148,107 +107,61 @@ in
> [...]
> -
> -      systemd.services.consul = {
> -        wantedBy = [ "multi-user.target" ];
> -        after = [ "network.target" ] ++ systemdDevices;
> -        bindsTo = systemdDevices;
> -        restartTriggers = [ config.environment.etc."consul.json".source ]
> -          ++ mapAttrsToList (_: d: d.source)
> -            (filterAttrs (n: _: hasPrefix "consul.d/" n) config.environment.etc);

`Significant enough for changelog entry` (the no-longer-using of `consul.d`)

In particular, this changes how users of the module need to write modular configs.

For example, a common way how we would define additional checks so far was to create more `consul.d` JSON files, e.g. like so:

```nix
{
  systemd.services.consul.restartTriggers = [
    config.environment.etc."consul.d/nginx-service.json".source
  ];

  environment.etc."consul.d/nginx-service.json" = {
    text = builtins.toJSON {
      service = {
        name = "nginx";
        checks = [
          {
            id = "nginx-status-page";
            name = "nginx status page";
            http = "http://localhost:80/nginx_status";
            interval = "1s";
            timeout = "1s";
          }
        ];
      };
    };
  };
}
```

I think we need to explain how this is to be translated to the new setup.

I guess there are 2 ways to do it:

1. `cfg.settingsFiles`
2. translating them to `checks = [ ]` as described in https://www.consul.io/docs/discovery/checks#multiple-check-definitions and putting them into `cfg.settings`.

Does one of these have more benefits / should we recommend one over the other?

For the second approach, does `type = format.type;` take care to concatenate lists if set from multiple different NixOS modules?
