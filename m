From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 06:32:00 +0000
Message-ID: <97702.rc486802172@nixpkgs.nixlore.dev>
In-Reply-To: <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev> <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#discussion_r486802172
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -891,7 +971,9 @@ in
>        in optional
>        (type == "oneshot" && (restart == "always" || restart == "on-success"))
>        "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'")
> -      cfg.services);
> +      cfg.services) ++ optional (cfg.tmpfiles.rules != [ ]) ''
> +        systemd.tmpfiles.`rules` is deprecated, please use systemd.tmpfiles.`paths`.
> +      '';

After the design of this new option will be reviewed and approved, perhaps we should also sprint over all the services that use `rules`, and switch them to `paths`?
