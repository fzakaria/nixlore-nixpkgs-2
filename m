From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Sun, 20 Aug 2023 23:01:21 +0000
Message-ID: <250302.c1685418764@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1685418764
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried enabling the needed config options with this:
```nix
  boot.kernelPatches = [{
    name = "waydroid";
    patch = null;
    extraStructuredConfig = with lib.kernel; {
      ANDROID_BINDER_IPC = yes;
      ANDROID_BINDERFS = yes;
      ANDROID_BINDER_DEVICES = "binder,hwbinder,vndbinder";
    };
  }];
```

Same assertion error, checked `config.boot.kernelPackages.kernel.config.isSet` with the required config and all return false on `x86_64` with the stock kernel and `aarch64` with the Asahi kernel. Might not be as simple as just enabling the option.
