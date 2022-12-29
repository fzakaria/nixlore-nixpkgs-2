From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Homer
Date: Thu, 29 Dec 2022 04:46:42 +0000
Message-ID: <152343.c1367069827@nixpkgs.nixlore.dev>
In-Reply-To: <152343@nixpkgs.nixlore.dev>
References: <152343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152343#issuecomment-1367069827
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect timing @estaroc - I just got round to setting this up yesterday. This is my WIP Homer derivation and setup. Once I'm happy with it, I'll submit a PR to Nixpkgs, but I'm not 100% sure I like the API yet. Suggestions are welcome! Regardless, it should be enough to get you started for now.

First, the Homer derivation. Unlike other solutions online, this uses `symlinkJoin` for adding assets, allowing the base Homer derivation to remain unmodified during use, and depending on no special Web server setup.

`pkgs/homer.nix`
```nix
{ lib, fetchzip, writeTextFile, runCommandLocal, symlinkJoin }:

let
  homer = fetchzip rec {
    pname = "homer";
    version = "22.11.2";
    url =
      "https://github.com/bastienwirtz/${pname}/releases/download/v${version}/${pname}.zip";
    hash = "sha256-kqD7hm4W51MTSxiYd+6O8Dbnf3c3E60av7x0HYVcAPQ=";
    stripRoot = false;

    passthru = {
      withAssets = { name ? null, config, extraAssets ? [ ] }:
        let nameSuffix = lib.optionalString (name != null) "-${name}";
        in symlinkJoin {
          name = "homer-root${nameSuffix}";
          paths = [
            homer
            (writeTextFile {
              name = "homer-configuration${nameSuffix}";
              text = builtins.toJSON config;
              destination = "/assets/config.yml";
            })
          ] ++ lib.optional (extraAssets != [ ])
            (runCommandLocal "homer-assets${nameSuffix}" { }
              (builtins.concatStringsSep "\n" (map (asset: ''
                mkdir -p $out/assets/${dirOf asset}
                ln -s ${asset} $out/assets/${asset}
              '') extraAssets)));
        };
    };
  };
in homer
```

Next, the derivation can be added in a Nixpkgs overlay, like so:

`configuration.nix`
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      homer = super.callPackage ./pkgs/homer { };
    })
  ];
}
```

Finally, you can create a customized Homer derivation like so. This can then be used as a directory root for a Web server.

```nix
pkgs.homer.withAssets {
  name = "homelab";
  config = {
    /* https://github.com/bastienwirtz/homer/blob/main/docs/configuration.md */
  };
  extraAssets = [
    /* Any extra assets (such as icons) to include.
    /* These can be referenced through "assets/" in the Homer configuration. */
  ];
}
```
