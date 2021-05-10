From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense2: 2.43.0 -> 2.45.0
Date: Mon, 10 May 2021 23:21:03 +0000
Message-ID: <122494.rc629743093@nixpkgs.nixlore.dev>
In-Reply-To: <122494.patch.2b9d79b12eff@nixpkgs.nixlore.dev>
References: <122494@nixpkgs.nixlore.dev> <122494.patch.2b9d79b12eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122494#discussion_r629743093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -7,25 +7,26 @@ assert enablePython -> pythonPackages != null;
> [...]
>    };
>  
>    buildInputs = [
>      libusb1
>      gcc.cc.lib
>    ] ++ lib.optional cudaSupport cudatoolkit
> -    ++ lib.optional enablePython pythonPackages.python;
> +    ++ lib.optionals enablePython [pythonPackages.python pythonPackages.pybind11 ];

```suggestion
    ++ lib.optionals enablePython (with pythonPackages; [ python pybind11 ]);
```
