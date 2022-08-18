From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Thu, 18 Aug 2022 17:48:19 +0000
Message-ID: <181171.r1077765567@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#pullrequestreview-1077765567
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the docs should be good with @fricklerhandwerk's suggestions. I also noticed though that there are still a few other places where we should suffix xdg-utils:
- `pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix`
- `pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix`
- `pkgs/applications/misc/avrdudess/default.nix`
- `pkgs/applications/misc/fff/default.nix`
- `pkgs/applications/networking/browsers/brave/default.nix`
- `pkgs/applications/networking/browsers/google-chrome/default.nix`
- `pkgs/applications/networking/browsers/offpunk/default.nix`
- `pkgs/applications/networking/instant-messengers/armcord/default.nix`
- `pkgs/applications/office/jabref/default.nix`
- `pkgs/applications/version-management/sparkleshare/default.nix`
- `pkgs/tools/admin/aws-sso-cli/default.nix`
- `pkgs/tools/bluetooth/blueman/default.nix`

Most of these are places where the wrapper is created indirectly through some other variable that includes `xdg-utils`, but some of them are just new updates to packages since this was started.
