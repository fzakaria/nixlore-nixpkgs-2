From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Thu, 19 Aug 2021 16:29:18 +0000
Message-ID: <134818.c902057723@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902057723
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested by adding your change in `overrideAttrs` like so
```nix
extraModulePackages = [ (config.boot.kernelPackages.v4l2loopback.overrideAttrs (old: {
  outputsToInstall = [ "out" ];
}))];
```

And unfortunately I still don't get the kernel driver. I wonder if it would be easier (and more intuitive) to package the utils separately as `v4l2loopback-ctl`?
