From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abricotine
Date: Wed, 01 Dec 2021 16:40:51 +0000
Message-ID: <148152.c983823154@nixpkgs.nixlore.dev>
In-Reply-To: <148152@nixpkgs.nixlore.dev>
References: <148152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148152#issuecomment-983823154
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the hacky workaround to at least try it out on NixOS (within an overlay or nix-shell or whatever)?

Right now, I've created this script that verifies if the config directory is not created:
- If it's not created, it creates it, copy the necessary files and set them as writable by the user.
- If it's already created, then it just verifies if the content is writable, and if not, then sets it.
- It receives as a parameter the path of the built Abricotine on `/nix/store`
```
#!/usr/bin/env bash

set -euo pipefail

CONFIG_PATH="$HOME/.config/Abricotine"

if [ ! -d "$CONFIG_PATH" ]; then
        SOURCE_SUBPATH="/opt/abricotine/resources/app.asar.unpacked/default"
        mkdir -p "$CONFIG_PATH/app"
        cp -R "$1$SOURCE_SUBPATH/dict" "$CONFIG_PATH/app/dict"
        cp -R "$1$SOURCE_SUBPATH/lang" "$CONFIG_PATH/app/lang"
        cp -R "$1$SOURCE_SUBPATH/templates" "$CONFIG_PATH/app/templates"
        cp -R "$1$SOURCE_SUBPATH/themes" "$CONFIG_PATH/app/themes"
        chmod -R u+w "$CONFIG_PATH/app/"
        echo "Executed"
else
        if [ ! -w "$CONFIG_PATH/app/dict" ]; then
                chmod -R u+w "$CONFIG_PATH/app/dict"
        fi
        if [ ! -w "$CONFIG_PATH/app/lang" ]; then
                chmod -R u+w "$CONFIG_PATH/app/lang"
        fi
        if [ ! -w "$CONFIG_PATH/app/templates" ]; then
                chmod -R u+w "$CONFIG_PATH/app/templates"
        fi
        if [ ! -w "$CONFIG_PATH/app/themes" ]; then
                chmod -R u+w "$CONFIG_PATH/app/themes"
        fi
fi
```

The main idea is that when you create a wrapper around the original binary (`makeWrapper`), you can set an option to run a certain command before the application, like [here](https://github.com/NixOS/nixpkgs/blob/b25f4f082dfecfd79cefbec489c7fe585d136f78/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix#L48). As we definitely need to use Electron, `makeWrapper` is a must step for packaging this.

Now, the idea is connecting this script and run it before running Abricotine. That would solve the issue. Now it is checking the best way to do that.
