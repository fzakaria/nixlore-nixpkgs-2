From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add option to delay renewal untill after other units
Date: Sat, 18 Mar 2023 09:11:13 +0000
Message-ID: <221363.rc1140975091@nixpkgs.nixlore.dev>
In-Reply-To: <221363.patch.c95e1ee6c2d8@nixpkgs.nixlore.dev>
References: <221363@nixpkgs.nixlore.dev> <221363.patch.c95e1ee6c2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221363#discussion_r1140975091
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
> @@ -352,3 +352,19 @@ systemd-tmpfiles --create
> [...]
> +is finished synchronizing the time.
> +
> +```
> +# install and enable systemd-time-wait-sync.service
> +systemd.additionalUpstreamSystemUnits = ["systemd-time-wait-sync.service"];
> +systemd.services.systemd-time-wait-sync.wantedBy = ["multi-user.target"];
> +# configure the acme services to wait for systemd-time-wait-sync.service
> +security.acme.defaults.after = ["systemd-time-wait-sync.service"]

```suggestion
security.acme.defaults.after = ["time-sync.target"]
```

see `man systemd.special`
