From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "The Stanley Parable" don't start on Steam
Date: Tue, 07 Jul 2020 12:49:45 +0000
Message-ID: <92572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92572
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the game has native linux support, but fails to start

it also don't work on other distros like Arch, Mint or Ubuntu

is that something we can fix in NixOS/our Steam package or does the game developer or steam has to fix it?

terminal output:

```
Installing breakpad exception handler for appid(steam)/version(1591251555)
[221910]Non-Steam Controller Configs Enabled: 1
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 221910, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 221910, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
Opted-in Controller Mask for AppId 221910: 0
Game update: AppID 221910 "", ProcID 17128, IP 0.0.0.0:0
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Starting app 221910
>>> Adding process 17128 for game ID 221910
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
>>> Adding process 17129 for game ID 221910
pid 17130 != 17129, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong
```

**To Reproduce**
Steps to reproduce the behavior:
1. open steam
2. start "The Stanley Parable"

**Expected behavior**
game works

**Additional context**
https://www.protondb.com/app/221910

Similar errors: https://github.com/NixOS/nixpkgs/issues/83603 

**Notify maintainers**
@abbradar

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.17, NixOS, 20.03.2262.2b417708c28 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2262.2b417708c28, nixos-hardware, nixos-unstable-20.09pre230335.9480bae3370"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92572
