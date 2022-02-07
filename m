From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland packages pkgconfig file in both -bin and -dev
Date: Mon, 07 Feb 2022 16:11:38 +0000
Message-ID: <157926.c1031644394@nixpkgs.nixlore.dev>
In-Reply-To: <157926@nixpkgs.nixlore.dev>
References: <157926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157926#issuecomment-1031644394
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos - I know what it is. I just stated that I don't know enough nix to do it.

The problem I have is flake.nix:

```
{
  inputs = {
    nixCargoIntegration.url = "github:yusdacra/nix-cargo-integration";
  };

  outputs = inputs: inputs.nixCargoIntegration.lib.makeOutputs {
    root = ./.;
    buildPlatform = "crate2nix";
    overrides = {
      crateOverrides = common: prev: {
        "wayland-sys" = prev: {
          buildInputs = (prev.buildInputs or []) ++ [common.pkgs.wayland];
          nativeBuildInputs = (prev.nativeBuildInputs or []) ++ [common.pkgs.pkgconfig];
        };
    };
  };
}
```

And use it with crate depending on wayland-sys.
