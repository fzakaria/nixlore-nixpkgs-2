From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/calibre-server): Add new http & auth options
Date: Wed, 28 Jun 2023 08:20:28 +0000
Message-ID: <216497.rc1244862125@nixpkgs.nixlore.dev>
In-Reply-To: <216497.patch.caa3c0f3d8b5@nixpkgs.nixlore.dev>
References: <216497@nixpkgs.nixlore.dev> <216497.patch.caa3c0f3d8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216497#discussion_r1244862125
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -26,44 +37,93 @@ in
> [...]
> +    systemd.services.calibre-server = {
> +      description = "Calibre Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = cfg.user;
> +        Restart = "always";
> +        ExecStart = "${pkgs.calibre}/bin/calibre-server ${lib.concatStringsSep " " cfg.libraries} ${execFlags}";

I would add the `package` option use something like:

```
${lib.getExe cfg.package}
```

See example in here: https://github.com/NixOS/nixpkgs/pull/237824
