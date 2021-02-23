From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Tue, 23 Feb 2021 10:57:06 +0000
Message-ID: <113976.c784114870@nixpkgs.nixlore.dev>
In-Reply-To: <113976@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#issuecomment-784114870
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the instructions and managed to it working in ungoogled-chromium. It'd be nice if it could be somewhat automated, (not a Nix Chromium expert)  but as far as ungoogled is concerned, it's a net benefit. :+1: 

I tried to use the Firefox derivation in `wrapFirefox` but it silently fails too:
```
with pkgs; wrapFirefox firefox-unwrapped {
    nixExtensions = [
      (ublock-origin-firefox // {
        extid = "uBlock0.firefox";
        })
    ];
  }
```

For the Firefox side, I will argue that, in its current state, it should be dropped or not aliased in top-level. If we include a Firefox addon derivation, it should be at least as good as the `fetchFirefoxAddon` based ones found in the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/packages/firefox.section.md) and in [NUR](https://github.com/nix-community/nur-combined/blob/eaaaf2add511fe45d85052bbcdd1ef8b6bf2c763/repos/rycee/pkgs/firefox-addons/generated-firefox-addons.nix#L1064). These can be declaratively installed and updated through Nix and/or Home-manager. This derivation does not support that, and afaict has nothing over those. It would be detrimental if the official-looking way to install ublock was worse in every way.
