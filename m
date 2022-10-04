From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alacritty: init
Date: Tue, 04 Oct 2022 17:18:22 +0000
Message-ID: <194233.c1267316748@nixpkgs.nixlore.dev>
In-Reply-To: <194233@nixpkgs.nixlore.dev>
References: <194233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194233#issuecomment-1267316748
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably we should work to *remove* trivial modules like those.

What I could see being useful, however, is making it easier to manually write configs with the mechanism suggested by Sandro and highlight the method more in the docs.

Maybe a `.globalConfigFile` attribute could be introduced to package derivations where only a single simple configuration file is needed? Then it would be possible to do something like:
```nix
etc.${pkgs.alacritty.globalConfigFile}.text = generators.toYaml {
  font = {
    normal = {
      family = preferredFontFamily;
      style = "Regular";
    };
    size = preferredFontSize;
  };
};
```

Maybe even add a `.configGenerator` so the package can also ensure the right format gets generated.
