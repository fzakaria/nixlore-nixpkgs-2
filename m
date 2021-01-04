From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 04 Jan 2021 06:55:27 +0000
Message-ID: <108366.rc551143149@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r551143149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accountsservice/0.6.42.nix b/pkgs/development/libraries/accountsservice/0.6.42.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  buildInputs = [ glib gobject-introspection polkit systemd ];
> +
> +  configureFlags = [ "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
> +                     "--localstatedir=/var" ];
> +  prePatch = ''
> +    substituteInPlace src/daemon.c --replace '"/usr/sbin/useradd"' '"${shadow}/bin/useradd"' \
> +                                   --replace '"/usr/sbin/userdel"' '"${shadow}/bin/userdel"'

```suggestion
    substituteInPlace src/daemon.c --replace '"/usr/sbin/useradd"' '"${shadow}/bin/useradd"' \
      --replace '"/usr/sbin/userdel"' '"${shadow}/bin/userdel"'
```
