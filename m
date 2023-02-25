From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.devhelp is empty
Date: Sat, 25 Feb 2023 00:08:00 +0000
Message-ID: <218091.c1444769398@nixpkgs.nixlore.dev>
In-Reply-To: <218091@nixpkgs.nixlore.dev>
References: <218091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218091#issuecomment-1444769398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Development documentation needs to be explicitly installed. One would either install it globally with a NixOS config:

```nix
{ pkgs }:
{
  {
    # Make sure devdoc outputs are installed.
  documentation = {
    dev.enable = true;
  };
  # Make sure legacy path is installed as well.
  environment.pathsToLink = [ "/share/gtk-doc" ];
  # Choose packages that you want to have development documentation available for.
  environment.systemPackages = [
    pkgs.glib
  ];
}
```

or run `devhelp` in `nix-shell` to get documentation for libraries your project uses.
