From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Mon, 17 Jan 2022 01:31:27 +0000
Message-ID: <152914.c1014056525@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1014056525
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GTK 4 widget factory is failing because it lacks the `playbin` element in `GST_PLUGIN_SYSTEM_PATH_1_0` environment variable (I have it in the global environment). You can also try `nix-shell -I nixpkgs=channel:nixos-unstable -p gtk4.dev --run gtk4-demo`.
