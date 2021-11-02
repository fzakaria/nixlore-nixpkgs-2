From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify RFC42 settings declarations using circular programs
Date: Tue, 02 Nov 2021 17:51:27 +0000
Message-ID: <144216.c957988706@nixpkgs.nixlore.dev>
In-Reply-To: <144216@nixpkgs.nixlore.dev>
References: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216#issuecomment-957988706
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is a bit too unintuitive. How about just
```nix
let
  settingsFormat = pkgs.formats.json {};
  configFile = settingsFormat.generate "foo-config.json" cfg.settings;
in
{
  options = {
    settings = lib.mkOption {
      type = lib.types.submodule {

        # Declare that the settings option supports arbitrary format values, json here
        freeformType = settingsFormat.type;
      };
    };
  };
  config.environment.etc."foo.json".source = configFile;
}
```
