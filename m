From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi-daemon: add ConfigurationDirectory to ensure avahi, avahi/services exist
Date: Mon, 30 Jan 2023 06:41:48 +0000
Message-ID: <213471.rc1090225134@nixpkgs.nixlore.dev>
In-Reply-To: <213471.patch.f531b17f7d85@nixpkgs.nixlore.dev>
References: <213471@nixpkgs.nixlore.dev> <213471.patch.f531b17f7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213471#discussion_r1090225134
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -275,6 +275,7 @@ in
>          BusName = "org.freedesktop.Avahi";
>          Type = "dbus";
>          ExecStart = "${pkgs.avahi}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf}";
> +        ConfigurationDirectory = concatStringsSep " " [ "avahi" "avahi/services" ];

What's the difference between this and
```
        ConfigurationDirectory = [ "avahi" "avahi/services" ];
```
