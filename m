From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Fix launching flatpaks with `DBusActivatable=true`
Date: Thu, 28 Sep 2023 03:15:33 +0000
Message-ID: <222678.rc1339467607@nixpkgs.nixlore.dev>
In-Reply-To: <222678.rc1339320175@nixpkgs.nixlore.dev>
References: <222678@nixpkgs.nixlore.dev> <222678.rc1339320175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222678#discussion_r1339467607
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/binary-path.patch b/pkgs/development/libraries/flatpak/binary-path.patch
> @@ -0,0 +1,29 @@
> [...]
> +-        flatpak = FLATPAK_BINDIR "/flatpak";
> ++      if (g_str_has_suffix (name, ".service"))
> ++      {
> ++        flatpak = "/run/current-system/sw/bin/flatpak";
> ++      } else {
> ++        if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
> ++          flatpak = "flatpak";
> ++      }

I could modify it to this: https://github.com/vlinkz/nixpkgs/commit/eabde3df7d442d583502abd9a0ffe4d52a780c96, however flatpak still won't work on non-NixOS as `flatpak-system-helper.service` needs to be startable, however the services are stuck in `~/.nix-profile/lib/systemd/{user,system}`.
