From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-plugins-good-1.18.0 does not build aarch64-linux
Date: Tue, 17 Nov 2020 21:46:27 +0000
Message-ID: <104099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104099
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-728849170 @samueldr found that the upgrade from gstreamer 0.16 to 0.18 broke `aarch64`: https://hydra.nixos.org/build/130355045/nixlog/42

```
Has header "bcm_host.h" : NO 

sys/rpicamsrc/meson.build:30:4: ERROR: Problem encountered: Could not find bcm_host.h. Please pass the location of this header via -Drpi-header-dir=/path
```

I think `bcm_host.h` is a RaspberryPi specific file and pulled in via `rpicamsrc`. I don't know though whether this could be build on general `aarch64-linux`, and if yes, how to get `bcm_host.h`, so some help is needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104099
