From: "nejucomo" <nejucomo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Sun, 17 Dec 2023 14:37:19 +0000
Message-ID: <106844.c1859190178@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-1859190178
X-GitHub-Login: nejucomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also still see this buggy behavior as of `'github:nixos/nixpkgs/aa9d4729cbc99dabacb50e3994dcefb3ea0f7447' (2023-12-14)` on nixos.

I searched for `"gi.repository.GLib.GError: gtk-icon-theme-error-quark: Icon 'emblem-symbolic-link' not present in theme Adwaita (0)" nix meld` and found only one link which is an upstream bug filed with the exact same symptoms:

- https://gitlab.gnome.org/GNOME/meld/-/issues/741

That ticket explains that the symptom is caused by missing `adwaita` icon theme, as suggested in https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-744059825 yet when I looked at https://github.com/NixOS/nixpkgs/commit/f02fc10d0dd79559de62e265da091d58f251a030 I noticed that both revisions explicitly include `gnome3.adwaita-icon-theme` (right before the diff's change).

So now I'm confused why I am still seeing this symptom (almost 3 years after the patch).

I found that when I explicitly install `gnome3.adwaita-icon-theme` in my profile this bug goes away.

**My installation method:**

Am I seeing this problem because of my unusual approach to installing nix packages? I have a flake which selects a set of packages to install which I then install/upgrade with `nix profile`, so the broken version looks sort of like this:

```
{
inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
# …
outputs = { nixpkgs, ... }:
  with nixpkgs.legacyPackages."x86_64-linux";
  symlinkJoin {
    name = "my-user-env";
    paths = [
      # …
      meld
  }; 
}
```

I modify this file in a local git repo, then do `nix profile install .` (or `nix profile upgrade …`).

If I include `gnome3.adwaita-icon-theme` in the `symlinkJoin` `paths`, then the bug goes away. Is there something about this installation method that prevents `meld` from properly including its runtime dependencies?

So I cannot tell if there's a nixpkgs bug for `meld` for the `nix-env -i` style flow or if the problem is only my installation method. If I devote more time to this, my next step is to read the `nixpkgs` source for `meld` to learn if my installation method deviates from say `nix-env -i` in some substantial way.
