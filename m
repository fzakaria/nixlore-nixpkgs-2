From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Fix launching flatpaks with `DBusActivatable=true`
Date: Wed, 27 Sep 2023 23:09:03 +0000
Message-ID: <222678.rc1339320175@nixpkgs.nixlore.dev>
In-Reply-To: <222678.patch.81b2e15c2cec@nixpkgs.nixlore.dev>
References: <222678@nixpkgs.nixlore.dev> <222678.patch.81b2e15c2cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222678#discussion_r1339320175
X-GitHub-Login: Artturin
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

I think this could be made to work on both nixos and non if the existence of `/run/...` path is checked
