From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Thu, 16 Mar 2023 21:13:52 +0000
Message-ID: <220761.rc1139364902@nixpkgs.nixlore.dev>
In-Reply-To: <220761.patch.a4eebda62e3e@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.patch.a4eebda62e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1139364902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  postInstall = ''
> +    substituteInPlace $out/${python3.sitePackages}/picosnitch.py \
> +      --replace 'os.execvp("bash", args)' 'return ui_dash()' \
> +      --replace 'os.execvp("sudo", args)' 'assert sys.argv[1] not in ["start", "stop", "restart", "start-no-daemon"], "picosnitch requires root privileges to run"' \
> +      --replace 'capeff & cap_sys_admin' 'sys.argv[1] not in ["start", "stop", "restart", "start-no-daemon"] or (capeff & cap_sys_admin)' \
> +      --replace 'picosnitch daemon' 'picosnitch daemon, WARNING: built in daemon mode is not supported on Nix, use picosnitch start-no-daemon or systemctl instead'
> +    echo "${serviceFile}" > ./picosnitch.service
> +    install -D -m0444 ./picosnitch.service $out/lib/systemd/system/picosnitch.service

```suggestion
    mkdir -p $out/lib/systemd/system/
    echo "${serviceFile}" > $out/lib/systemd/system/picosnitch.service
```
