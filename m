From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/mullvad-vpn:_add_cross-platform_availabil?= =?utf-8?q?ity_announcement_to_re=E2=80=A6?=
Date: Tue, 11 Oct 2022 22:45:11 +0000
Message-ID: <195594.rc992835884@nixpkgs.nixlore.dev>
In-Reply-To: <195594.patch.c73dff83f92d@nixpkgs.nixlore.dev>
References: <195594@nixpkgs.nixlore.dev> <195594.patch.c73dff83f92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195594#discussion_r992835884
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -265,6 +265,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> 
>  - The Wordpress module got support for installing language packs through `services.wordpress.sites.<site>.languages`.
> 
> +- The `mullvad-vpn` module is now available cross-platform, instead of being limited to only x86_64.

Thanks for handling this!

However, I think the more important thing to call out is that the default package changed -- this means that users who relied on the GUI will need to add the `mullvad-vpn` package to their system (or change the package back) in order to access the GUI.

Maybe something like: "The default package for `services.mullvad-vpn.package` was changed to `pkgs.mullvad`, allowing cross-platform usage of Mullvad. `pkgs.mullvad` only contains the Mullvad CLI tool, so users who rely on the Mullvad GUI will want to change it back to `pkgs.mullvad-vpn`, or add `pkgs.mullvadvpn` to their environment."
