From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Mon, 19 Jul 2021 07:33:10 +0000
Message-ID: <130594.c882314490@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-882314490
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By looking at the source of XKB, Hyper does not seem to be a real keycode, so it can't be simply mapped from the hwdb. You have to make a simple XKB layout to swap the keys. It's actually pretty easy on NixOS:
```nix
{
  services.xserver = {
    enable = true;
    layout = "us+hyper";

    extraLayouts.hyper = {
      description = "Right Alt as Hyper key";
      languages = [ ];
      symbolsFile = pkgs.writeText "hyper" ''
        partial modifier_keys
        xkb_symbols "hyper" {
          key <RALT> { [ Hyper_R ] };
          modifier_map Mod3 { <HYPR>, Hyper_R };
        };
      '';
    };

  };

}
```
