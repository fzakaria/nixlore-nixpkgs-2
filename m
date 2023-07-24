From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fanout: init fanout oneshot module
Date: Mon, 24 Jul 2023 22:28:35 +0000
Message-ID: <245246.rc1272821545@nixpkgs.nixlore.dev>
In-Reply-To: <245246.patch.1f222c38d442@nixpkgs.nixlore.dev>
References: <245246@nixpkgs.nixlore.dev> <245246.patch.1f222c38d442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245246#discussion_r1272821545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fanout.nix b/nixos/modules/config/fanout.nix
> @@ -0,0 +1,50 @@
> [...]
> +    boot.extraModprobeConfig = ''
> +      options fanout buffersize=${builtins.toString cfg.bufferSize}
> +    '';
> +
> +    systemd.services.fanout = {
> +      description = "Bring up /dev/fanout devices";
> +      script = ''
> +        MAJOR=`${pkgs.gnugrep}/bin/grep fanout /proc/devices | ${pkgs.gawk}/bin/awk '{print $1}'`

```suggestion
        MAJOR=$(${pkgs.gnugrep}/bin/grep fanout /proc/devices | ${pkgs.gawk}/bin/awk '{print $1}')
```
