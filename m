From: "bphenriques" <bphenriques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hunspell dictionaries require per-user installation.
Date: Tue, 14 Nov 2023 12:12:36 +0000
Message-ID: <95455.c1810090950@nixpkgs.nixlore.dev>
In-Reply-To: <95455@nixpkgs.nixlore.dev>
References: <95455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95455#issuecomment-1810090950
X-GitHub-Login: bphenriques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this and I was unable to use the `hunspellWithDicts`. What I did in my home-manager:
```nix
  xdg.configFile = {
    "hunspell/en_US.aff".source = "${pkgs.hunspellDicts.en_US}/share/hunspell/en_US.aff";
    "hunspell/en_US.dic".source = "${pkgs.hunspellDicts.en_US}/share/hunspell/en_US.dic";
    "hunspell/pt_PT.aff".source = "${pkgs.hunspellDicts.pt_PT}/share/hunspell/pt_PT.aff";
    "hunspell/pt_PT.dic".source = "${pkgs.hunspellDicts.pt_PT}/share/hunspell/pt_PT.dic";
  };

  home.sessionVariables = {
    DICPATH = "${config.xdg.configHome}/hunspell";
  };
```

`DICPATH` is undocumented but afaik as I found, it can contain a **single** search path.

Edit: Not using `systemPackages as I prefer an per-user approach. Might look into adding to home-manager.
