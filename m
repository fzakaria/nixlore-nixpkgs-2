From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Tue, 06 Oct 2020 21:06:00 +0000
Message-ID: <99604.rc500595686@nixpkgs.nixlore.dev>
In-Reply-To: <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r500595686
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -0,0 +1,98 @@
> +import ./make-test-python.nix ({ pkgs, lib, ...} :
> +
> +let
> +  cagebreakConfigfile = pkgs.writeText "config" ''
> +    workspaces 1
> +    escape C-t
> +    bind t exec env DISPLAY=:0 ${pkgs.xterm}/bin/xterm -cm -pc

What annoys me about this is that the DISPLAY environment variable is `:1` inside the VM, but when I test cagebreak locally (started as a nested wayland session within Sway) the `DISPLAY` environment variable is properly set to `:0`.
This might be a bug with cagebreak being launched by an X11 session manager (lightdm).
