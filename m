From: "stuv" <stuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyd: keyd-application-mapper not working from nix settings.
Date: Tue, 04 Jul 2023 21:20:47 +0000
Message-ID: <241557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241557
X-GitHub-Login: stuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Application specific remapping](https://github.com/rvaiya/keyd#application-specific-remapping-experimental)

This is not yet working from the services.keyd settings, as that all writes to default.conf and not app.conf.

### Steps To Reproduce
Steps to reproduce the behavior:
1.

Add yourself to the keyd group:

`usermod -aG keyd <user>`

The user group keyd doesn't exit. The `keyd-application-mapper` command does work, but it seems the application specific part isn't working with the current default.nix of keyd.

### Expected behavior
I like to have the application specific settings of the keyd-applicationd daemon.

Also the `man keyd` command doesn't work, as the keyd program is not in the PATH. Maybe the manual could still be included?

Currently testing the command(brightnessctl set 5%-) option to bind with one of the keys. So far no luck, but I am not yet sure whether this is because of the implementation in nix, as there is no group keyd, so I don't know who I need to give access to the video group.

### Notify maintainers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241557
