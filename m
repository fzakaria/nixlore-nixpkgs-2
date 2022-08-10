From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: interception-tools does not function whatsoever
Date: Wed, 10 Aug 2022 19:36:46 +0000
Message-ID: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon configuring interception tools correctly (the configuration is at the bottom), it doesn't do anything to change the behavior of the keys as the configuration mentions. The configuration has been done as the documentation suggests, to my knowledge.

Also, it doesn't install `uinput` if i `services.interception-tools.enable = true;`. nor `intercept-input`.
This is my entire configuration repository: https://git.sr.ht/~monaaraj/nixos-config

### Steps To Reproduce
Steps to reproduce the behavior:
1.I set, in my default.nix file:
```nix
      services.interception-tools = {
        enable = true;
        plugins = [ pkgs.interception-tools-plugins.dual-function-keys ];
        udevmonConfig = ''
          - JOB: "intercept-input -g $DEVNODE | dual-function-keys -c ./dual-function-keys.yml | uinput -d $DEVNODE"
            DEVICE:
              NAME: "SEMICO USB Keyboard"
        '';
      };
```
2. Create a file in the same directory as my default.nix, called `dual-function-keys.yml`, with the contents:
```yml
TIMING:
  TAP_MILLISEC: 200
  DOUBLE_TAP_MILLISEC: -1

MAPPINGS:
  - KEY: KEY_CAPSLOCK
    TAP: KEY_ESC
    HOLD: KEY_LEFTMETA
```
3. Rebuild. Notice that the `uinput` and `intercept-input` haven't been installed. Also, the behavior described in `dual-function-keys.yml` as well as `udevmonConfig` is not being executed by interception-tools. **NOTE THAT YOU NEED TO CHANGE THE `NAME` FIELD TO YOUR OWN KEYBOARD, IF YOU'RE GOING TO TEST THIS CONFIGURATION.**

### Expected behavior
Installs `uinput` and `intercept-input`, and when my capslock is tapped, it acts as escape. if my capslock is held with any other key, it would act as SUPER
### Notify maintainers
@vyp @ncfavier 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

/nix/store/83l8wwrx7xs3mh9sbbj6whmyx8y4cz36-stdenv-linux/setup:14: command not found: shopt
_nix_shell_clean_tmpdir: command not found: rm

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185967
