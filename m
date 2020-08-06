From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Thu, 06 Aug 2020 20:05:40 +0000
Message-ID: <94444.c670165702@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-670165702
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it is the same error as noted in https://bugs.archlinux.org/task/65580
>  segfault at 7f00ba6ca298 ip 00007f00b992a526 sp 00007ffe24f628c0 error 4 cpu 1 in iris_dri.so[7f00b8eaf000+db7000]

The segfault only occurs if I specify 

```nix
  config = {
    environment.variables = {
      MESA_LOADER_DRIVER_OVERRIDE = "iris";
    };
    hardware.opengl.package = (pkgs.mesa.override {
      galliumDrivers = [ "nouveau" "virgl" "swrast" "iris" ];
    }).drivers;
  };
```

On unstable. Removing this just results in all of the applications that want to use Iris not finding it, such as Chromium.
