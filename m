From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Fri, 15 Sep 2023 16:29:52 +0000
Message-ID: <255070.c1721549934@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-1721549934
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae I was actually thinking in a similar direction! Specifically, we could keep track of every deployed configuration's drivers by exposing the `package` derivation from `nixos/modules/hardware/opengl.nix` using `systemPackages` and `pathsToLink`:

```nix
let
  package = pkgs.buildEnv {
    name = "drivers";
    paths = [ config.hardware.opengl.package ] ++ config.hardware.opengl.extraPaths;
    postBuild = ''
      mkdir drivers
      mv * drivers/
    '';
  };
in
{
  environment.systemPackages = [ package ];
  environment.pathsToLink = [ "/drivers" ];
}
```

With this, we'd have access to (NB "booted") `/run/booted-system/sw/drivers/lib/libcuda.so` and to (NB "current") `/run/current-system/sw/drivers/lib/{dri,gbm,...}` (whatever breaks alacritty in the example above), which we could symlink to from `/run/opengl-driver/lib`. I'd say this feels brittle and too many symlinks to me at a glance, but it's something we definitely could make to work.

Observation: with this solution people switching from `hardware.opengl.enable = false` to `true` won't be able to use CUDA apps without a reboot, because `/run/booted-system` will stay the same, i.e. it won't contain any `libcuda.so`
