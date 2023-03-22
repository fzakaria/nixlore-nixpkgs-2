From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Wed, 22 Mar 2023 00:34:17 +0000
Message-ID: <206983.c1478764244@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#issuecomment-1478764244
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the latest `nixpkgs` with patch from this PR, I can't start netbox successfully.

```
Mar 22 08:24:33 carmina systemd[1]: Starting NetBox migrations...
Mar 22 08:24:35 carmina netbox[74931]: Operations to perform:
Mar 22 08:24:35 carmina netbox[74931]:   Apply all migrations: admin, auth, circuits, contenttypes, dcim, django_rq, extras, ipam, sessions, social_django, taggit, tenancy, users, virtualization, wireless
Mar 22 08:24:36 carmina netbox[74931]: Running migrations:
Mar 22 08:24:36 carmina netbox[74931]:   No migrations to apply.
Mar 22 08:24:36 carmina netbox[74931]:   Your models in app(s): 'social_django' have changes that are not yet reflected in a migration, and so won't be applied.
Mar 22 08:24:36 carmina netbox[74931]:   Run 'manage.py makemigrations' to make new migrations, and then re-run 'manage.py migrate' to apply them.
Mar 22 08:24:36 carmina systemd[1]: netbox-migration.service: Deactivated successfully.
Mar 22 08:24:36 carmina systemd[1]: Finished NetBox migrations.
Mar 22 08:24:36 carmina systemd[1]: netbox-migration.service: Consumed 2.723s CPU time, no IP traffic.
```

I guess the error is introduced by [the 5.1.0 update of social-auth-app-django](https://github.com/NixOS/nixpkgs/pull/221647). We may need to pin an older version in the package file.

I have tried following [NixOS wiki](https://nixos.wiki/wiki/Overlays) to override `social-auth-app-django` in an overlay. However, neither overriding `netbox` or just override `python3` package works for me.

Is this because `python3` has already be overriden by this package?

https://github.com/NixOS/nixpkgs/blob/297c4f66bafbe65e8b27fe914c9aaa625bce2a18/pkgs/servers/web-apps/netbox/default.nix#L11-L15
