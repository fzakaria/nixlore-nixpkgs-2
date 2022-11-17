From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats: apply lib.generators.toINIWithGlobalSection with flag
Date: Thu, 17 Nov 2022 21:25:16 +0000
Message-ID: <201569.c1319224528@nixpkgs.nixlore.dev>
In-Reply-To: <201569@nixpkgs.nixlore.dev>
References: <201569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201569#issuecomment-1319224528
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I have some difficulty in building a module with this. If you follow the pattern for freeform type like 
```
let
  cfg = config.services.foobar;
  settingsFormat = pkgs.formats.ini { withGlobalSection = true; };
in {
...
  settings = lib.mkOption {
    type = lib.types.submodule {
      freeformType = settingsFormat.type;
    };
    default = { };
    description = lib.mdDoc ''
      foobar
    '';
  };
...
};
```
then you are forced to have `sections` and `globalSection` options in the config, like `services.foobar.settings.globalSection.a = 1;`.

I will close for now and think about it.
