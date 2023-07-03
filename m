From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Mon, 03 Jul 2023 08:48:40 +0000
Message-ID: <188086.c1617651570@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1617651570
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ThinkChaos,

I've published a couple of extensions in my overlay, e.g. [vimium](https://github.com/michaeladler/nur-packages/blob/master/pkgs/chromium-vimium/default.nix). This is how I use them in home-manager:

```nix
xdg.configFile =
      let
        extensionJson = extensionPkg:
          let
            allFiles = builtins.readDir "${extensionPkg}/share/${extensionPkg.pname}";
            fname = with builtins; head (attrNames (lib.filterAttrs (k: v: lib.hasSuffix "json" k) allFiles));
          in
          {
            name = "chromium/External Extensions/${fname}";
            value.source = "${extensionPkg}/share/${extensionPkg.pname}/${fname}";
          };

        myExtensions = with pkgs; [
          chromium-vimium
          chromium-floccus
        ];
      in
      listToAttrs (map extensionJson myExtensions);
```

That's good enough for me and zero maintenance since I wrote auto-update scripts for the extensions I use.
