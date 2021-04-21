From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_12: python support missing
Date: Wed, 21 Apr 2021 18:21:40 +0000
Message-ID: <119931.c824264700@nixpkgs.nixlore.dev>
In-Reply-To: <119931@nixpkgs.nixlore.dev>
References: <119931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119931#issuecomment-824264700
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following extract seems to work so far:

```nix
...
let
  # https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/overrides.nix
  postgresql_12_plpython38 = pkgs.postgresql_12.overrideAttrs (attrs: {
    buildInputs = attrs.buildInputs or [] ++ [ pkgs.python38 ];
    configureFlags = attrs.configureFlags or [] ++ [ "--with-python" ];
    # https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319490896
    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ pkgs.python38 ];
  });
...
```
