From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sun, 20 Sep 2020 15:07:47 +0000
Message-ID: <98299.rc491700373@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.cb764dbc24d5@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.cb764dbc24d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r491700373
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12134,7 +12134,22 @@ in
> [...]
> +      withEfi = false;
> +      withImportd = false;
> +      withHomed = false;
> +      withPortabled = false;
> +      dbus = null;
> +      cryptsetup = null;
> +      lvm2 = null;
> +    };

Huuuh, so we pull in another systemd here, to bootstrap dbus, which is being used by systemd?

Did you check if it'll become a runtime dependency?

I'm not sure if this is the right path forward - also see https://github.com/NixOS/nixpkgs/issues/98094 for another bootstrap systemd leaking in :-/
