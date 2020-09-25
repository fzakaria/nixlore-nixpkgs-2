From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 16:40:07 +0000
Message-ID: <98299.rc495106907@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc491700373@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc491700373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495106907
X-GitHub-Login: arianvp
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

Systemd's DBUS dependency is _only_ used in its test suite (which we disable); so we should be able to just set `dbus = null` on our toplevel `systemd` instead of providing a secondary version of `systemd` here...  

Source:

https://github.com/systemd/systemd/blob/master/meson_options.txt#L338-L339
