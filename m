From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Wed, 19 Jan 2022 18:42:01 +0000
Message-ID: <153343.c1016759457@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1016759457
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

context of ccache.nix:55
```nix
    # target configuration
    (mkIf (cfg.packageNames != []) {
      nixpkgs.overlays = [
        (self: super: genAttrs cfg.packageNames (pn: super.${pn}.override { stdenv = builtins.trace "with ccache: ${pn}" self.ccacheStdenv; }))
```
so the `nixpkgs.linuxPackages_latest.override` attribute is missing

but `nixpkgs.linuxPackages_latest.kernel.override` exists:
```
$ nix repl '<nixpkgs>'
nix-repl> pkgs.linuxPackages_latest.kernel.override
```
probably this will not work, cos not implemented
```nix
programs.ccache.packageNames = [ "linuxPackages_latest.kernel" ];
```
