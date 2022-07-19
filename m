From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Tue, 19 Jul 2022 00:33:53 +0000
Message-ID: <181963.rc923962068@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923710664@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923710664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923962068
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-Gfo2S1t5Kdy+8TEDS4M5yhyRShvzQIljdE0MQK1CL+4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    mkdir -p "$out/bin"

Not really, I guess. I think it is finally up to you as there are no strong reasons, but here are my naive thoughts:

One of the reasons that I didn't want to put ble.sh in `bin` is that unfortunately, a certain amount of users do not read README at all but just download ble.sh and try to run `ble.sh` as an independent executable by manually changing the permission. I am a bit afraid that ble.sh located in `bin` would promote it unexpectedly because typical users do not have an idea that scripts to source can also be placed in `PATH`.

Another thing is that ble.sh might conflict with the existing script name users make. This is what I noticed after several years since I named `ble.sh`, but it seems `ble.sh` is a typical name for a small script that users put commands to control the state of Bluetooth Low Energy. If it is present in e.g. `~/bin`, `source ble.sh` will pick up such a script and source it.

My original point was that if there is a standard way to achieve that, my preference is to follow the standard way even if it might have fork/exec overhead. The intent of putting `ble.sh` in `bin` is not so clear for everyone and is thus confusing inherently. Also, I feel the fork/exec overhead of nix commands seems to be a general problem that affects all the similar packages of bash configurations and should be solved consistently among all such packages.
