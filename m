From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop unable to import 'yubikey' Python module
Date: Sat, 24 Dec 2022 10:26:51 +0000
Message-ID: <202295.c1364505108@nixpkgs.nixlore.dev>
In-Reply-To: <202295@nixpkgs.nixlore.dev>
References: <202295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202295#issuecomment-1364505108
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

The error is caused by a dependency on yubikey-manager5, while yubioath-desktop still needs yubikey-manager4, because the python libs had breaking changes (see https://github.com/Yubico/yubikey-manager-qt/issues/328).

By dropping the `yubikey-manager` dependency to `yubikey-manager4`, this can be fixed.

A workaround:
```nix
nixpkgs.config.packageOverrides = pkgs: {
   yubioath-desktop = pkgs.yubioath-desktop.override { yubikey-manager = pkgs.yubikey-manager4; };
}; 
```

A suggested fix:

Change https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/misc/yubioath-desktop/default.nix:

```diff
, yubikey-personalization
-, yubikey-manager
+,yubikey-manager4
, makeWrapper
```

and 

```diff
-  pythonPath = [ yubikey-manager ];
+  pythonPath = [ yubikey-manager4 ];
```

I know that this package is dropped in master (https://github.com/NixOS/nixpkgs/pull/202411) but this could be a relatively simple fix for 22.11, before changing to the new flutter-based gui.

Thanks!
