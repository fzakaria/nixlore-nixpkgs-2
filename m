From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: include systemd unit
Date: Thu, 30 Sep 2021 18:20:49 +0000
Message-ID: <137679.c931557476@nixpkgs.nixlore.dev>
In-Reply-To: <137679@nixpkgs.nixlore.dev>
References: <137679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137679#issuecomment-931557476
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can tell that manually defining a systemd service and launching opensnitchd works fine for me:
```
  systemd = {
    services = {
      opensnitch = {
        description = "Opensnitch Application Firewall Daemon";
        wants = ["network.target"]; 
        after = ["network.target"]; 
        wantedBy = ["multi-user.target"];
        path = [ pkgs.iptables ];
        serviceConfig = {
          Type = "simple";
          PermissionsStartOnly = true;
          ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /etc/opensnitch/rules"; 
          ExecStart = "${pkgs.opensnitch}/bin/opensnitchd -rules-path /var/lib/opensnitch/rules"; 
          Restart = "always";
          RestartSec = 30;
        };
        enable = true;
      };
    };
  };
```
Using this enables `opensnitch` daemon. After launching `opensnitch-ui` the daemon starts blocking application requests as expected.

This is how the systemd file currently looks as provided by opensnitch daemon on NixOS unstable:
```
[Unit]
Description=OpenSnitch is a GNU/Linux port of the Little Snitch application firewall.
Documentation=https://github.com/gustavo-iniguez-goya/opensnitch/wiki
Wants=network.target
After=network.target

[Service]
Environment=PATH=/nix/store/xbv02l47l34dgc02w11v38n38mn704zm-iptables-1.8.7/bin
Type=simple
PermissionsStartOnly=true
ExecStartPre=/nix/store/lglxa6zjxag1dy0d0lygb34jwv1s65g6-coreutils-8.32/bin/mkdir -p /var/lib/opensnitch/rules
ExecStart=/nix/store/4kfbmflvvhrbrjbxq5xz3phrhglfwlkb-opensnitch-1.3.6/bin/opensnitchd -rules-path /var/lib/opensnitch/rules
Restart=always
RestartSec=30

[Install]
WantedBy=multi-user.target
``` 
whereas the manually defined systemd service file which is working looks like this:
``` 
[Unit]
After=network.target
Description=Opensnitch Application Firewall Daemon
Wants=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/9ksblw1v19rvyq6km2dcrkkawr9z320n-glibc-locales-2.32-54/lib/locale/locale-archive"
Environment="PATH=/nix/store/d7fx1xwjdsvrypivnmp0pd2s2invphz8-iptables-1.8.7/bin:/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin:/nix/store/li07j4a263fbfp3rg96hlnb06dspvqk4-findutils-4.7.0/bin:/nix/store/gpjwx73lj7bynf2z0gamlwy47dzxdbml-gnugrep-3.6/bin:/nix/store/z3pg7gk6bxlgr5kjxfkac7y61ywqc026-gnused-4.8/bin:/nix/store/n5j5fjn60nhck658j9ab84k8n9z24n1r-systemd-247.6/bin:/nix/store/d7fx1xwjdsvrypivnmp0pd2s2invphz8-iptables-1.8.7/sbin:/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/sbin:/nix/store/li07j4a263fbfp3rg96hlnb06dspvqk4-findutils-4.7.0/sbin:/nix/store/gpjwx73lj7bynf2z0gamlwy47dzxdbml-gnugrep-3.6/sbin:/nix/store/z3pg7gk6bxlgr5kjxfkac7y61ywqc026-gnused-4.8/sbin:/nix/store/n5j5fjn60nhck658j9ab84k8n9z24n1r-systemd-247.6/sbin"
Environment="TZDIR=/nix/store/ivqhm3wp18bq6462bfc0hqs5jyvh0j7v-tzdata-2020f/share/zoneinfo"



ExecStart=/nix/store/4kfbmflvvhrbrjbxq5xz3phrhglfwlkb-opensnitch-1.3.6/bin/opensnitchd -rules-path /etc/opensnitch/rules
ExecStartPre=/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin/mkdir -p /etc/opensnitch/rules
PermissionsStartOnly=true
Restart=always
RestartSec=30
Type=simple
```

I'm not sure which other environment variables are required to get this to work ...
