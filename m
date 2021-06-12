From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `interception-tools` service no longer working
Date: Sat, 12 Jun 2021 15:54:05 +0000
Message-ID: <126681.c860071968@nixpkgs.nixlore.dev>
In-Reply-To: <126681@nixpkgs.nixlore.dev>
References: <126681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126681#issuecomment-860071968
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output of the generated configuration file:

```
$ cat /nix/store/1d442lnl74qs3chdw1x51zybrkad0aby-udevmon.yaml
- JOB: "intercept -g $DEVNODE | caps2esc | uinput -d $DEVNODE"
  DEVICE:
    EVENTS:
      EV_KEY: [KEY_CAPSLOCK, KEY_ESC]
```

It seems like the PATH is wrong and the binaries are not being detected from their location in the nix store:

```sh
$ ls /nix/store/r4dw5nhkaqa3bd5x03aj5zlhwxvw4lpr-interception-tools-0.6.6/bin/
intercept  mux  udevmon  uinput
```

~~Additionally, it seems like the `caps2esc` binary is not there?~~ It seems like the `caps2esc` plugin was always in a separate derivation.

For now I've switched to manually specifying the binaries path like below:

```nix
# Map CapsLock to Esc on single press and Ctrl on when used with multiple keys.
services.interception-tools = {
  enable = true;
  plugins = [ pkgs.interception-tools-plugins.caps2esc ];
  udevmonConfig = ''
    - JOB: "${pkgs.interception-tools}/bin/intercept -g $DEVNODE | ${pkgs.interception-tools-plugins.caps2esc}/bin/caps2esc | ${pkgs.interception-tools}/bin/uinput -d $DEVNODE"
      DEVICE:
        EVENTS:
          EV_KEY: [KEY_CAPSLOCK, KEY_ESC]
  '';
};
```
