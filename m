From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: 100%CPU since glib 2.74.1
Date: Tue, 15 Nov 2022 20:26:35 +0000
Message-ID: <201324.c1315825676@nixpkgs.nixlore.dev>
In-Reply-To: <201324@nixpkgs.nixlore.dev>
References: <201324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201324#issuecomment-1315825676
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @bobby285271, thanks for the quick response, and sorry that your PR slipped my attention. I probably didn't search for issues correctly.

I "recreated" your patch with the following overlay (on top of github:nixos/nixpkgs/fc07622617a373a742ed96d4dd536849d4bc1ec6) and can confirm it fixes my gnome-keyring issue:

```nix
final: prev: {
  gnome = prev.gnome // {
    gnome-keyring = (prev.gnome.gnome-keyring.override {
      glib = prev.glib.overrideAttrs (a: rec {
        patches = a.patches ++ [
          (final.fetchpatch {
            url =
              "https://gitlab.gnome.org/GNOME/glib/-/commit/2a36bb4b7e46f9ac043561c61f9a790786a5440c.patch";
            sha256 = "b77Hxt6WiLxIGqgAj9ZubzPWrWmorcUOEe/dp01BcXA=";
          })
        ];
      });
    });
  };
}
```

I'm gonna stick with that until the massive rebuild is done as this appears in nixos-unstable 🙂 

Side note because I realized I had a gnome-keyring overlay since a while that I stumbled over again investigating this:
```nix
.overrideAttrs (a: {
      NIX_CFLAGS_COMPILE =
        ''-DGNOME_KEYRING_DAEMON="/run/wrappers/bin/gnome-keyring-daemon"'';
    })
```
I think without that that pam daemon would spawn "$out/bin/gnome-keyring-daemon" w/o `cap_ipc_lock=ep` and IIRC there was some warning about insecure memory being used. Is that something you considered and worthwhile to open a PR for it?
