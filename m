From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 20 Dec 2021 17:37:20 +0000
Message-ID: <140860.c998136421@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-998136421
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#126832 was reverted because of #149539, there's a second attempt at #151105.

The workaround I'm using is

```nix
{
  environment.sessionVariables.GIO_EXTRA_MODULES = "${config.services.gvfs.package}/lib/gio/modules";
  environment.variables.GIO_EXTRA_MODULES = mkForce config.environment.sessionVariables.GIO_EXTRA_MODULES;
}
```

You can add dconf and glib-networking modules as needed.
