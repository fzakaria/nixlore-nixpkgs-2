From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-flashback: fix crash on start due to not finding .desktops
Date: Wed, 28 Dec 2022 22:59:18 +0000
Message-ID: <208060.rc1058640691@nixpkgs.nixlore.dev>
In-Reply-To: <208060.patch.933b978fb93b@nixpkgs.nixlore.dev>
References: <208060@nixpkgs.nixlore.dev> <208060.patch.933b978fb93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208060#discussion_r1058640691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-flashback.nix b/nixos/tests/gnome-flashback.nix
> @@ -0,0 +1,57 @@
> [...]
> +  testScript = { nodes, ... }: let
> +    user = nodes.machine.config.users.users.alice;
> +    uid = toString user.uid;
> +    bus = "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/${uid}/bus";
> +    xauthority = "/run/user/${uid}/gdm/Xauthority";
> +    display = "DISPLAY=:0.0";
> +    env = "${bus} XAUTHORITY=${xauthority} ${display}";
> +    gdbus = "${env} gdbus";

Does not appear to be used.
