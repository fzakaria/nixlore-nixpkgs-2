From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ardour: default VS2 plugins not found.
Date: Tue, 09 Nov 2021 20:27:44 +0000
Message-ID: <145245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145245
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Typically, softwares put the LV2 plugins in `$out/lib/lv2/` (see for example [this module](https://github.com/musnix/musnix/blob/master/modules/base.nix#L69) that setup the environment variables). In Ardour, the default plugins (like `a-reverb`) are instead in `$out/lib/ardour6/LV2`... 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure in your nixos configuration something like: `environment.variables = {LV2_PATH = "~/.nix-profile/lib/lv2/:~/.lv2:/nix/var/nix/profiles/default/lib/lv2:/var/run/current-system/sw/lib/lv2";}`, log out/log in.
2. Open ardour
2. Add a track via `Track > Add Track`
3. `View > Show editor mixer`
4. Right click on `Fader` in the new window, New plugin > plugin selector. See that `a-reverb` is not present.


### Notify maintainers

@goibhniu @magnetophon @mitchmindtree

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145245
