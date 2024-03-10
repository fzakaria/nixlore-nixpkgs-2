From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider moving user supplied PipeWire config to a separate file.
Date: Sun, 10 Mar 2024 16:20:30 +0000
Message-ID: <205289.c1987284082@nixpkgs.nixlore.dev>
In-Reply-To: <205289@nixpkgs.nixlore.dev>
References: <205289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205289#issuecomment-1987284082
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the originally reported problem doesn't exist anymore.

There's now a deprecation warning both when using `services.pipewire.config` or `environment.etc."pipewire/pipewire.conf.d/roap.conf"`.

The way this should be configured now is:

```nix
extraConfig.pipewire."roap" = {
  "context.modules" = [this can be closed.
    { name = "libpipewire-module-raop-discover"; }
   ];
 };
```

… and with this, my pipewire doesn't fail to restart.

Sure, the ROAP module still is a bit buggy, but that's already reported in the upstream issue tracker and nothing NixOS-specific.
