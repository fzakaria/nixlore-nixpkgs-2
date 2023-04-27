From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Thu, 27 Apr 2023 13:46:44 +0000
Message-ID: <227916.rc1179186796@nixpkgs.nixlore.dev>
In-Reply-To: <227916.rc1176914600@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.rc1176914600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1179186796
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -0,0 +1,121 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}";
> +        StateDirectory = "lldap";
> +        WorkingDirectory = "%S/lldap";
> +        User = "lldap";
> +        Group = "lldap";
> +        DynamicUser = true;

> DynamicUser does not work well with EnvironmentFile

This has been resolved by a discussion over in matrix at `#systemd:nixos.org`[^1][^2]

---

@LongerHV 

[^1]: https://logs.nixos.dev/room/!DBFhtjpqmJNENpLDOv:nixos.org/?anchor=$fL3B7t12f6ChTkGLDQ4Hfxf19gOhunNwk0P7ieFcn5k&offset=26
[^2]: https://matrix.to/#/!DBFhtjpqmJNENpLDOv:nixos.org/$DFn18I9A_VqnVWPmoulBQ3y-uK-HxP6hbKSmlwtmPb8?via=nixos.org&via=matrix.org&via=nixos.dev


> I am not sure how `DynamicUser` handles a home directory. We need to make sure that `sqlite` database is persisted, since it is the default.

Are you okay with the [response I gave](https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1176971904)?
I would like to mark this as resolved, if that's okay with you :)
