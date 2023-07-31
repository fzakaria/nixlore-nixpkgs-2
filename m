From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set multiple targets with Btrbk
Date: Mon, 31 Jul 2023 09:57:34 +0000
Message-ID: <241662.c1658054519@nixpkgs.nixlore.dev>
In-Reply-To: <241662@nixpkgs.nixlore.dev>
References: <241662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241662#issuecomment-1658054519
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to reemphasize that `volume`, `subvolume` and `target` are subsections, "eating" multiple options below as its own children, instead of an option in the raw config file. This is explicitly mentioned in [`btrbk.conf(5)`](https://digint.ch/btrbk/doc/btrbk.conf.5.html). But in Nix, defs in attrsets are position-independent, so we define this sections-subsection-option relationship as nested ones to match its logical meaning.

Probably you want:

```nix
{
  onCalendar = "hourly";
  settings = {
    snapshot_create       = "onchange";
    snapshot_preserve     = "24h 14d 12w *m";
    snapshot_preserve_min = "1h";
    target_preserve       = "24h 14d 12w *m";
    target_preserve_min   = "1h";
    subvolume."/mnt/btrbk-d/d" = {
      snapshot_dir = "/mnt/btrbk-d/snaps";
      target."/mnt/back1/snaps" = {}; # In case of no sub-options.
      target."/mnt/back2/snaps" = {};
    };
  };
}
```

Typically btrbk also need a top-level `volume` including every subvolumes inside. But I guess you do not have a btrfs root and only mount them in `/mnt`. Probably omitting `volume` also works but I'm not sure.
