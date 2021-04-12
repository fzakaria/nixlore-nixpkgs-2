From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ardour does not find LADSPA Plugins
Date: Mon, 12 Apr 2021 22:11:30 +0000
Message-ID: <119265.c818276223@nixpkgs.nixlore.dev>
In-Reply-To: <119265@nixpkgs.nixlore.dev>
References: <119265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119265#issuecomment-818276223
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in `home.sessionVariables` within my home manager config:

```nix
        # Plugin paths.
        DSSI_PATH   = "$HOME/.dssi:$HOME/.nix-profile/lib/dssi:/run/current-system/sw/lib/dssi";
        LADSPA_PATH = "$HOME/.ladspa:$HOME/.nix-profile/lib/ladspa:/run/current-system/sw/lib/ladspa";
        LV2_PATH    = "$HOME/.lv2:$HOME/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2";
        LXVST_PATH  = "$HOME/.lxvst:$HOME/.nix-profile/lib/lxvst:/run/current-system/sw/lib/lxvst";
        VST_PATH    = "$HOME/.vst:$HOME/.nix-profile/lib/vst:/run/current-system/sw/lib/vst";
        VST3_PATH   = "$HOME/.vst3:$HOME/.nix-profile/lib/vst3:/run/current-system/sw/lib/vst3";
```

From memory it worked after adding this, though I think I've only used LV2 plugins (don't think I've tested ladspa plugins yet). If not using home-manager, there's probably some way to set these env vars in the regular nix config.

All that said, I agree it would be nice if we could have all these plugin path env vars set by default, or some other solution that was a little easier. Perhaps nixpkgs could have some convention where, any audio plugin host (i.e. ardour, reason, etc) enables these paths in a user's config by default if included? I'm unsure where exactly that option should live though.
