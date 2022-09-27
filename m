From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbox-terminal: init at 0.12.0
Date: Tue, 27 Sep 2022 04:36:33 +0000
Message-ID: <189425.rc980725497@nixpkgs.nixlore.dev>
In-Reply-To: <189425.rc979984757@nixpkgs.nixlore.dev>
References: <189425@nixpkgs.nixlore.dev> <189425.rc979984757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189425#discussion_r980725497
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/marble.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/marble.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    vala
> +    gtk3

On the `wip/gtk4` branch, gtk3 is only required for the `gtk-update-icon-cache` command. If gtk3 is omitted, a error is thrown at install phase, not build phase.

```
> FileNotFoundError: [Errno 2] No such file or directory: 'gtk-update-icon-cache'
>
> FAILED: install script '/nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/bin/python3.10 /build/source/build-aux/meson/postinstall.py 42.alpha0' exit code 1, stopped
```
