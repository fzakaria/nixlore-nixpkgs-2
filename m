From: "monomadic" <monomadic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Sat, 31 Oct 2020 06:32:30 +0000
Message-ID: <94315.c719892849@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-719892849
X-GitHub-Login: monomadic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not at all new to nix, had this issue a while back, fixed it, and a month later, it's back after a revert to the newest MESA. It seems to be quite a widespread issue, what's going on with the mesa driver team that this was released like this for for so long?

I fixed it also by pinning nixpkgs in `configuration.nix`:

``` nix
{
  nixpkgs.overlays = [
    (self: super:
      let
        nixpkgs-mesa = builtins.fetchTarball
          "https://github.com/nixos/nixpkgs/archive/bdac777becdbb8780c35be4f552c9d4518fe0bdb.tar.gz";
      in { mesa_drivers = (import nixpkgs-mesa { }).mesa_drivers; })
  ];

hardware.opengl.package = pkgs.mesa_drivers;
}
```
