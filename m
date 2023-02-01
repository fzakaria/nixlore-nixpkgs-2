From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi-daemon: add ConfigurationDirectory to ensure avahi, avahi/services exist
Date: Wed, 01 Feb 2023 20:42:40 +0000
Message-ID: <213471.rc1093709223@nixpkgs.nixlore.dev>
In-Reply-To: <213471.rc1090225134@nixpkgs.nixlore.dev>
References: <213471@nixpkgs.nixlore.dev> <213471.rc1090225134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213471#discussion_r1093709223
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -275,6 +275,7 @@ in
>          BusName = "org.freedesktop.Avahi";
>          Type = "dbus";
>          ExecStart = "${pkgs.avahi}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf}";
> +        ConfigurationDirectory = concatStringsSep " " [ "avahi" "avahi/services" ];

My version results in "ConfigurationDirectory=avahi avahi/services" which was the syntax I found in systemd-docs, your version evaluates and creates two entries:

```
ConfigurationDirectory=avahi 
ConfigurationDirectory=avahi/services
```

I was unable to find another package having multiple items at this option but as services is just a sub-directory I just it with just this one and seems to work as well.
