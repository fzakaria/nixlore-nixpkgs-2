From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium in container `Fontconfig error: Cannot load default config file: No such file: (null)`
Date: Wed, 15 Jul 2026 09:07:47 +0000
Message-ID: <176081.c4978850825@nixpkgs.nixlore.dev>
In-Reply-To: <176081@nixpkgs.nixlore.dev>
References: <176081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-4978850825
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution proposed in https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1145825623 can be simplified like so:

```diff
           "--no-sandbox"
           "--disable-gpu"
         ];
-        Env = [
-          "FONTCONFIG_FILE=${pkgs.fontconfig.out}/etc/fonts/fonts.conf"
-          "FONTCONFIG_PATH=${pkgs.fontconfig.out}/etc/fonts/"
-        ];
       };
+      contents = [ pkgs.fontconfig.out ];
     };
     devShells.x86_64-linux.default = pkgs.mkShell {
```

since all paths in `contents` are linked to the root of the image, meaning `${pkgs.fontconfig.out}/etc/fonts/` gets linked to `/etc/fonts/`, which is the canonical font config path. (you can also optionally add `pkgs.fontconfig.bin` to get access to the fontconfig binaries if needed).

Additionally, as mentioned [here](https://discourse.nixos.org/t/fixing-fonts-in-nix-container-images/62586), if you want more than the default DejaVu font packaged with fontconfig, you need to symlink the font directory to `/usr/share/`:

```diff
           "--no-sandbox"
           "--disable-gpu"
         ];
       };
       contents = [
         pkgs.fontconfig.out
       ];
+      fakeRootCommands = ''
+        #!${pkgs.bashNonInteractive}
+        mkdir -p usr/share
+        ln -s /share/fonts usr/share/fonts
+      '';
     };
     devShells.x86_64-linux.default = pkgs.mkShell {
```

or, if you're using fonts from the `texlivePackages` package set (which places fonts at `/fonts` instead of `/share/fonts`), use `ln -s /fonts usr/share/fonts`.

I don't think I consider this a bug, but it's certainly confusing behavior if you're not used to playing with fonts.
