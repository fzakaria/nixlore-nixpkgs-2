From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Tue, 03 Jan 2023 22:26:27 +0000
Message-ID: <195521.c1370287525@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#issuecomment-1370287525
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i came around here by random and noticed that this PR fixes the font issues i had with some steam games for a longer time and no one could help me. 
As a "workaround" for personal flake its enough to have something like

```
let 
  fontsPkg = pkgs: (pkgs.runCommand "share-fonts" { preferLocalBuild = true; } ''
    mkdir -p "$out/share/fonts"
    font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
    find ${toString (config.fonts.fonts)} -regex "$font_regexp" \
      -exec ln -sf -t "$out/share/fonts" '{}' \;
  '');
in
{
  nixpkgs.config.packageOverrides = pkgs: {
    steam = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        (fontsPkg pkgs)
      ];
    };
  };
}
```

But as its a manual step and getting the fonts into the FHS at the right place that would drastically improve the UX for unity games.
The game where i recognized that the most was Universim which was basically unplayable due half of the texts were missing.

If a separate list for the games (like it was suggested) or relying on the font config is a better solution is a bit above my knowledge here, but would be sad if the PR/Fix gets stale, as its fixing issues which resulted in a very bad UX.
