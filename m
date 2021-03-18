From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Support for MoneroOcean's XMRig fork
Date: Thu, 18 Mar 2021 12:36:42 +0000
Message-ID: <116741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116741
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
@MoneroOcean, a mining pool, maintains a fork of XMRig which adds the benefit of automatic algorithm switching.

I have created following overlay which seems to work fine.

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      xmrig = super.xmrig.overrideAttrs (old: {
        version = "6.10.0-mo2";
        src = super.fetchFromGitHub {
          owner = "MoneroOcean";
          repo = "xmrig";
          rev = "v6.10.0-mo2";
          sha256 = "0n140d9lq677ssb5r58xgj6ksd9zfbv26lx16bska70198fijpdx";
        };
      });
    })
  ];
}
```

The question is if anyone is interested in having it implemented as a separate package, replace the [existing package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/xmrig/default.nix#L30), or if it should be integrated as an option to a new XMRig systemd service (which would also be a nice-to-have, such as `services.xmrig.moneroocean.enable = true`)

**Notify Maintainers:**
@fpletz
@kim0

**Metadata**

* homepage URL: https://moneroocean.stream/
* source URL: https://github.com/MoneroOcean/xmrig
* license: gpl3
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116741
