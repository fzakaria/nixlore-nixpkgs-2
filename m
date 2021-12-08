From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Wed, 08 Dec 2021 21:56:51 +0000
Message-ID: <149715.rc765276498@nixpkgs.nixlore.dev>
In-Reply-To: <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev> <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#discussion_r765276498
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -55,45 +58,6 @@ in
>          StateDirectory = "jellyfin";
>          CacheDirectory = "jellyfin";
>          ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";

Since upstream's systemd service already has an `ExecStart=`, systemd will complain that the service is not of type oneshot. You'll need to override `ExecStart=` instead of appending to it, which you can do by adding an empty `ExecStart=` (see `man systemd.service` under `ExecStart=`):

```suggestion
        ExecStart = [
          ""
          "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'" 
        ];
```
