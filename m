From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: added navidrome service
Date: Wed, 01 Jul 2020 15:15:49 +0000
Message-ID: <91366.c652480069@nixpkgs.nixlore.dev>
In-Reply-To: <91366@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366#issuecomment-652480069
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I'm trying your approach but I don't understand if the RFC you've cited is implemented. The examples in your link don't work.
However I subdivided the module options into:
* `user`
* `group`
* `musicFolderPermission` (same approach of the transmission module)
* `virtualHost` (default `null`)
* `settings` which contains all the package settings documented on the [official site](https://www.navidrome.org/docs/usage/configuration-options)

Then I overwrite `settings` with `DataFolder = "/var/lib/navidrome/"`. At this point I need to build the TOML file starting from `settings`, the idea in the RFC is to do something like:
```
environment.etc."navidrome".source = formats.toml.format.generate pkgs "settings.toml" cfg.settings;
```
Then in `systemd.services.navidrome.environment` I could set `ND_CONFIGFILE = environment.etc."navidrome/settings.toml"` so when the service is started it correctly uses his config file.
The problem is that `lib.formats` doesn't even exists, I receive the error `attribute 'formats' missing`.
I saw that there exist `toJSON` but not `toTOML`: https://github.com/NixOS/nix/issues/2967

I could put a custom `writeTOML` like [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/corerad.nix) but I don't like to add useless dependencies.
```
writeTOML = name: x:
    pkgs.runCommandNoCCLocal name {
      passAsFile = ["config"];
      config = builtins.toJSON x;
      buildInputs = [ pkgs.go-toml ];
    } "jsontoml < $configPath > $out";
```
I'll push my new commit so you can read the code, obviously it doesn't work but it's to make you understand better if what I wrote is not enough.

@rnhmjoj Thank you for your answer, all clear. Obviously if you want to answer my last questions you're welcome too.
