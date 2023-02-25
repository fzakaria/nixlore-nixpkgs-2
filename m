From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.devhelp is empty
Date: Sat, 25 Feb 2023 14:14:21 +0000
Message-ID: <218091.c1445128839@nixpkgs.nixlore.dev>
In-Reply-To: <218091@nixpkgs.nixlore.dev>
References: <218091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218091#issuecomment-1445128839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would not install it for all packages on your system, only for those listed in `environment.systemPackages` and you typically would not add libraries there.

For shell, you will want to pass something like the following to your `mkShell`.

```nix
env = {
  XDG_DATA_DIRS = lib.makeSearchPathOutput "devdoc" "share" [pkgs.glib pkgs.gtk4 pkgs.pango];
};
```

In the past, I vaguely recall the developer documentation sometime being picked up to `XDG_DATA_DIRS` by accident for libraries in `buildInputs` by some setup-hook but I do not think that happens any more so you are better of listing them explicitly.
