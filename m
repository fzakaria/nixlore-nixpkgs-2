From: "Roger" <Roger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add flashrom to fwupd in order to support StarBook Mk V
Date: Thu, 29 Feb 2024 19:37:47 +0000
Message-ID: <153238.c1971831242@nixpkgs.nixlore.dev>
In-Reply-To: <153238@nixpkgs.nixlore.dev>
References: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238#issuecomment-1971831242
X-GitHub-Login: Roger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue while trying to use fwupd in my StarBook Mk VI. Since the PR to use meson in flashrom was closed because meson is not yet stable, even in latest version. I ended up copying and patching flashrom package [here](https://github.com/Roger/flashrom-meson-nix/) and using it as an overlay, with that you can enable flashrom like this:

```nix
  services.fwupd = {
    enable = true;
    package = pkgs.fwupd.override {
      enableFlashrom = true;
    };
  };
```

And with that, I was able to update coreboot.
