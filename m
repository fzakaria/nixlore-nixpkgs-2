From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nixos: Explain better NixOS specific Systemd stuff
Date: Sun, 27 Sep 2020 09:03:47 +0000
Message-ID: <98661.rc495549271@nixpkgs.nixlore.dev>
In-Reply-To: <98661.rc495057554@nixpkgs.nixlore.dev>
References: <98661@nixpkgs.nixlore.dev> <98661.rc495057554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98661#discussion_r495549271
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/service-mgmt.xml b/nixos/doc/manual/administration/service-mgmt.xml
> @@ -62,11 +69,63 @@ Jan 07 15:55:57 hagbard systemd[1]: Started PostgreSQL Server.
> [...]
> +   that has a Systemd file at <literal>#pkg-out#/lib/systemd/user/</literal>, you
> +   don't have to write a NixOS module, or configure a
> +   <link linkend="opt-systemd.user.services">
> +   <literal>systemd.user.services</literal></link>. You can imperatively enable it
> +   by adding the package's attribute to <link linkend="opt-environment.systemPackages">
> +   <literal>systemd.packages</literal></link> and then do this (e.g):
> +<screen>
> +<prompt>$ </prompt>mkdir -p ~/.config/systemd/user/default.target.wants

From experience, I can confirm this is the correct way to enable user services. 
Using `systemctl --user enable` will create a link that will break once the package hash changes and the directory may not exist.
