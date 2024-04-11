From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-cpufreq: should start on boot if enabled
Date: Thu, 11 Apr 2024 18:57:17 +0000
Message-ID: <126320.c2050323379@nixpkgs.nixlore.dev>
In-Reply-To: <126320@nixpkgs.nixlore.dev>
References: <126320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126320#issuecomment-2050323379
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicoo

Thought this might be caused due to some false overwrites in the module config, so I decided to try out rewriting the systemd service. Doesn't work either...

```nix

  systemd.services.auto-cpufreq =
    let
      cfg = config.services.auto-cpufreq;
      cfgFilename = "auto-cpufreq.conf";
      cfgFile = format.generate cfgFilename cfg.settings;

      format = pkgs.formats.ini { };
    in
    {
      description = "auto-cpufreq - Automatic CPU speed & power optimizer for Linux";
      wants = [ "multi-user.target" ];
      after = [ "multi-user.target" ];

      serviceConfig = {
        Type = "simple";
        User = "root";
        Restart = "on-failure";
        ExecStart = lib.mkForce [ "${lib.getExe pkgs.auto-cpufreq} --daemon --config ${cfgFile}" ];
      };
    };
```

```nix
  auto-cpufreq = with prev; auto-cpufreq.overrideAttrs (oldAttrs: {
    # https://github.com/AdnanHodzic/auto-cpufreq/issues/661
    patches = oldAttrs.patches ++ [ ./modifications/auto-cpufreq_pipe-log-spam.patch ];

    # manually creating the systemd service due to this one with overwrites not working...
    # (see /nixos/lnix/default.nix)
    postInstall = ''
      # copy script manually
      cp ${oldAttrs.src}/scripts/cpufreqctl.sh $out/bin/cpufreqctl.auto-cpufreq

      # systemd service
      mkdir -p $out/lib/systemd/system
      #cp ${oldAttrs.src}/scripts/auto-cpufreq.service $out/lib/systemd/system
    '';
  });
```

```shell
$ sc-status auto-cpufreq.service
○ auto-cpufreq.service - auto-cpufreq - Automatic CPU speed & power optimizer for Linux
     Loaded: loaded (/etc/systemd/system/auto-cpufreq.service; enabled; preset: enabled)
     Active: inactive (dead)
```

```shell
$ cat /etc/systemd/system/auto-cpufreq.service
[Unit]
After=multi-user.target
Description=auto-cpufreq - Automatic CPU speed & power optimizer for Linux
Wants=multi-user.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/ar5wxfgqbzc84zy1yimj1s0yf7a63qba-glibc-locales-2.38-44/lib/locale/locale-archive"
Environment="PATH=/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin:/nix/store/rk067yylvhyb7a360n8k1ps4lb4xsbl3-coreutils-9.3/bin:/nix/store/rk067yylvhyb7a360n8k1ps4lb4xsbl3-coreutils-9.3/bin:/nix/store/q7x6rjg6ya1gsg068fxj1sgf1k2n144n-findutils-4.9.0/bin:/nix/store/r1lp9kxlrc6h7vrba90gm6i94s31xvvx-gnugrep-3.11/bin:/nix/store/29w8hg0fis0pl3j4d3v0p02aicyw10lv-gnused-4.9/bin:/nix/store/dzp7d4k1d94s1x49p9171mvcsfyxr7bj-systemd-254.6/bin:/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/sbin:/nix/store/rk067yylvhyb7a360n8k1ps4lb4xsbl3-coreutils-9.3/sbin:/nix/store/rk067yylvhyb7a360n8k1ps4lb4xsbl3-coreutils-9.3/sbin:/nix/store/q7x6rjg6ya1gsg068fxj1sgf1k2n144n-findutils-4.9.0/sbin:/nix/store/r1lp9kxlrc6h7vrba90gm6i94s31xvvx-gnugrep-3.11/sbin:/nix/store/29w8hg0fis0pl3j4d3v0p02aicyw10lv-gnused-4.9/sbin:/nix/store/dzp7d4k1d94s1x49p9171mvcsfyxr7bj-systemd-254.6/sbin"
Environment="TZDIR=/nix/store/i6nk8llh46f2xjzc5h8j83kwwr1w3kx0-tzdata-2024a/share/zoneinfo"
ExecStart=/nix/store/yfmy07a1fsjvkly4f7s46rcq4293radg-python3.11-auto-cpufreq-1.9.9/bin/auto-cpufreq --daemon --config /nix/store/ssbbdkqwf1xj5ywysfnch7i2ginqc1cp-auto-cpufreq.conf
Restart=on-failure
Type=simple
User=root
WorkingDirectory=
```
