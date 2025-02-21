From: "koenhendriks" <koenhendriks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `logiops`
Date: Fri, 21 Feb 2025 17:36:44 +0000
Message-ID: <226575.c2675166177@nixpkgs.nixlore.dev>
In-Reply-To: <226575@nixpkgs.nixlore.dev>
References: <226575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226575#issuecomment-2675166177
X-GitHub-Login: koenhendriks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @kylechui

I've got my setup from your example and everything works but only if I manually run the binary using

 ```bash
sudo /run/current-system/sw/bin/logid
```
It doesn't seem to start at boot or after a rebuild.

My config
``` 
# Logiops settings
  systemd.services.logiops = {
    description = "An unofficial userspace driver for HID++ Logitech devices";
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.logiops}/bin/logid";
    };
  };

  # Configuration for logiops
   environment.etc."logid.cfg".text = ''
    devices: (
    {
        name: "Wireless Mouse MX Master 3";

        buttons: (
            {
                cid: 0xc3;
                action =
                {
                    type: "Gestures";
                    gestures: (
                        {
                            direction: "Right";
                            mode: "OnRelease";
                            action =
                            {
                                type: "Keypress";
                                keys: ["KEY_LEFTMETA", "KEY_LEFTCTRL", "KEY_RIGHT"];
                            };
                        },
                        { 
                            direction: "Left";
                            mode: "OnRelease";
                            action =
                            {
                                type: "Keypress";
                                keys: ["KEY_LEFTMETA","KEY_LEFTCTRL", "KEY_LEFT"];
                            };
                        },
                        { 
                            direction: "None";
                            mode: "OnRelease";
                            action =
                            {
                                type: "Keypress";
                                keys: ["KEY_LEFTMETA","KEY_W"];
                            };
                        }
                    );
                };
            },
        );
    }
    );
    '';
```
Am I missing something?
