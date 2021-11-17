From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: packages that support cross compilation fail to build on platforms that are cross compilation targets
Date: Wed, 17 Nov 2021 08:07:28 +0000
Message-ID: <145726.c971331986@nixpkgs.nixlore.dev>
In-Reply-To: <145726@nixpkgs.nixlore.dev>
References: <145726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145726#issuecomment-971331986
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested that deleting the linker configuration for a target fixes that target, and it does.

Instead of deleting `.cargo/config.toml`, would it be better to delete the linker configuration of each target? This way other configuration is still there.

I've tested that this script works to fix apkeep, and it does. It simply loads the configuration, removes linker configuration for each target and then saves it.

```py
#!/usr/bin/env nix-shell
#! nix-shell -i python3 -p python3 python3Packages.toml
from os import path
import toml


if path.exists(".cargo/config.toml"):
    config = toml.load(open(".cargo/config.toml"))

    for target in config.get("target",{}).values():
        if "linker" in target:
            del target["linker"]

    toml.dump(config,open(".cargo/config.toml", "w"))
```
```toml
# .config/cargo.toml
[target.aarch64-unknown-linux-gnu]
linker = "aarch64-linux-gnu-gcc"
```
