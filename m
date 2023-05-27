From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome SIGTRAP when a window is moved in the activities view
Date: Sat, 27 May 2023 11:03:40 +0000
Message-ID: <234408.c1565352026@nixpkgs.nixlore.dev>
In-Reply-To: <234408@nixpkgs.nixlore.dev>
References: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408#issuecomment-1565352026
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any extensions enabled? Is that on X11 or Wayland? Could you please get the output of `bt full` in `coredumpctl gdb $pid` with the following installed (where `pid` is from the output of `coredumpctl`)?

```nix
environment.enableDebugInfo = true;
environment.systemPackages = [
  # Explicitly install to get debug symbols.
  pkgs.gnome.gnome-shell
  pkgs.gnome.mutter
  pkgs.gnome.gnome-session
  pkgs.glib
  pkgs.gjs
  pkgs.spidermonkey_102
];
```

Do not forget to re-login after switching to that configuration or run `coredumpctl` with `NIX_DEBUG_INFO_DIRS=/run/current-system/sw/lib/debug` environment variable, since `nixos-rebuild switch` cannot update environment variables for running programs.
