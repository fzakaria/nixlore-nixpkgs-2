From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 07 Jul 2020 19:03:44 +0000
Message-ID: <92621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to recreate this pull request since I deleted my fork, this was the old one: #91366
I'll continue the discussion here.

> I hate to make suggestions and not follow through.

@aanderse don't worry, at the end with I solved generating a json instead of the a toml:

> Navidrome also supports JSON and YML config files, if it makes it easier for you

@deluan thank you, now it writes a `settings.json` file in `/etc/navidrome/settings.json`

In conclusion the module options are:
* `navidrome.enable`
* `navidrome.user` and `navidrome.group` (defaults are `navidrome` both for user and group)
* `navidrome.musicFolderPermissions` (default is `755`)
* `navidrome.settings` that is if type `type.attrs` and reflects the official navidrome settings. I chose to always overwrite with defaults value for `DataFolder` and `ConfigFile`.

I point out as it's impossible to build the derivation without `navidrome.settings.MusicFolder` and a error is thrown. I think this is ok as it wouldn't make any sense to execute `navidrome` without a music folder.

In my opinion it should me mergeable now, I hope the commit comment is ok, I don't want to try a new rebase...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92621
base-commit: fcd447bfed52b95d8e63314c0e8ab3c01649dfdc
