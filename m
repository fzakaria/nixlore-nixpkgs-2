From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 20:48:25 +0000
Message-ID: <105739.rc557689413@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc557372599@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc557372599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557689413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -34,6 +34,18 @@ in
>            Configuration for Nomad. See the <link xlink:href="https://www.nomadproject.io/docs/configuration">documentation</link>
>            for supported values.
>          '';
> +        example = literalExample ''
> +          # A minimal config example:
> +          data_dir = "/var/lib/''${config.systemd.services.nomad.serviceConfig.StateDirectory}";

My preferred way is to only provision the data/state directory if the user hasn't "customized" it. In [this example](https://github.com/NixOS/nixpkgs/pull/106697) there is a `dataDir` option, but the same idea can apply here:
```
serviceConfig = mkMerge [
  { # standard options
  }
  (mkIf (cfg.settings.data_dir == "/var/lib/nomad") { StateDirectory = "nomad"; })
];
```

I take special care to explain to the sysadmin their responsibilities, if any:
> The directory or NFS/SMB network share where MPD reads music from. If left
as the default value this directory will automatically be created before
the MPD server starts, otherwise the sysadmin is responsible for ensuring
the directory exists with appropriate ownership and permissions.

Why? See the [motivation section](https://github.com/NixOS/nixpkgs/pull/106697#issue-537600068) of the mentioned PR.
