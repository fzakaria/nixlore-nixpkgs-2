From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildLayeredImage has surprising behaviour wrt. symlink paths on different backends
Date: Mon, 04 Jan 2021 13:47:44 +0000
Message-ID: <107021.c753984110@nixpkgs.nixlore.dev>
In-Reply-To: <107021@nixpkgs.nixlore.dev>
References: <107021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107021#issuecomment-753984110
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scratch the above, my assumptions were wrong. Here's what I now think is going on, seen only from the perspective of an overlayfs setup (forget about zfs, I've no idea what process the clone/snapshot mechanism uses to make this magically "work" and to what extent it actually "works")

Given the snippet:

```
let
  # Bad
  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/560201da661a4c916d0732e3bab8a77084485659.tar.gz";

  # Good
  # nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/560201da661a4c916d0732e3bab8a77084485659~1.tar.gz";

  pkgs = import nixpkgs { config = {}; overlays = []; };

  real = pkgs.writeTextDir "dir/real" "contents";
  symlink = pkgs.runCommandNoCC "symlink" {} ''
    ln -s ${real} $out
  '';
in
pkgs.dockerTools.buildLayeredImage {
  name = "symlink-image";
  contents = [symlink];
}
```

We get an image which has a layer  `39fff2240b0ade19727688458df91f31732033aae12885daeb34064a8b4e3ac2/layer.tar` containing:

```
 drw-r--r--       0/0             0 /nix/
 drw-r--r--       0/0             0 /nix/store/
 lrwxrwxrwx  nobody/nogroup       0 /nix/store/qh48dhi2rgxhrg26pssvgcxc2mvw1ddk-symlink --> /nix/store/v1v4cb7xyplfhqkk7jnfwh5y7h1r4x5r-real
 dr-xr-xr-x  nobody/nogroup       0 /nix/store/qh48dhi2rgxhrg26pssvgcxc2mvw1ddk-symlink/dir/
 -r--r--r--  nobody/nogroup       8 /nix/store/qh48dhi2rgxhrg26pssvgcxc2mvw1ddk-symlink/dir/real
```

This, I think, is the main culprit. If we go to the prior commit (the commented nixpkgs revision) the problem does not exist, and the corresponding layer looks like this:

```
 lrwxrwxrwx    root/root          0 /nix/store/qh48dhi2rgxhrg26pssvgcxc2mvw1ddk-symlink --> /nix/store/v1v4cb7xyplfhqkk7jnfwh5y7h1r4x5r-real
```

Which looks much more correct and doesn't have more than one entry for `/nix/store/qh48dhi2rgxhrg26pssvgcxc2mvw1ddk-symlink` with one being a symlink (correct) and the other (implicitly) a directory.

In other words, I believe this is a bug and was introduced in #91084 specifically in 560201da661a4c916d0732e3bab8a77084485659 and relates to how disparate entries are somehow created because of some wonky symlink traversal. :smile_cat: 

cc @utdemir @purcell
