From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: check for duplicate config keys
Date: Sun, 21 May 2023 13:35:00 +0000
Message-ID: <231467.c1556182218@nixpkgs.nixlore.dev>
In-Reply-To: <231467@nixpkgs.nixlore.dev>
References: <231467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231467#issuecomment-1556182218
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to check key by key instead so that it can give an error message with the duplicated keyname but the following snippet failed  even with a proper config:
```
    assertions = let
      compareKey = lowerCaseSettingName:
        lib.lists.count (y: lib.strings.toLower y == lowerCaseSettingName) (attrNames cfg.settings);
      in[{ assertion = if cfg.settings.X11Forwarding then cfgc.setXAuthLocation else true;
                    message = "cannot enable X11 forwarding without setting xauth location";}
        ]
      ++ (forEach (attrNames cfg.settings) (x: {
                    assertion = compareKey (lib.strings.toLower x) > 1;
                    message =  "Duplicate sshd config key ${x}; does your capitalization match the option's?";
                  }))
```
but another pair of eyeballs might be able to see it more clearly
