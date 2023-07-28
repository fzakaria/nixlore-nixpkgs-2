From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Fri, 28 Jul 2023 09:18:38 +0000
Message-ID: <245184.rc1277315936@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1273004482@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1273004482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1277315936
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +    systemd.services.audiobookshelf = {
> +      description = "Audiobookshelf is a self-hosted audiobook and podcast server";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      serviceConfig = {

@savyajha  I agree with most of your suggestions, but disagree on this one. I don't think the shell script in `wrapper.nix` adds any real overhead, and I think that it's more difficult for maintenance if these details are defined in both `wrapper.nix` and this module.

I am pro simplicity. My personal service that I recently created looks like this:
```nix
systemd.services.audiobookshelf = {
  description = "Audiobookshelf is a self-hosted audiobook and podcast server";
  after = [ "network.target" ];
  wantedBy = [ "multi-user.target" ];

  serviceConfig = {
    Type = "simple";
    User = cfg.user;
    Group = cfg.group;
    WorkingDirectory = cfg.dataDir;
    ExecStart = "${cfg.package}/bin/audiobookshelf --host ${cfg.host} --port ${toString cfg.port}";
    Restart = "on-failure";
  };
};
```

Note that I do not manually define the config and metadata directories, and I instead use the more standard `dataDir`. As defined in [`wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/audiobookshelf/wrapper.nix), config and metadata directories default to `$PWD/config` and `$PWD/metadata` respectively. In practice, this will be `/var/lib/audiobookshelf/{config,metadata}`.
