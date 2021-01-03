From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-*: pass in overridden libpcap in all-packages.nix
Date: Sun, 03 Jan 2021 13:39:52 +0000
Message-ID: <96950.rc551007473@nixpkgs.nixlore.dev>
In-Reply-To: <96950.rc550914069@nixpkgs.nixlore.dev>
References: <96950@nixpkgs.nixlore.dev> <96950.rc550914069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96950#discussion_r551007473
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20462,12 +20462,16 @@ in
> [...]
>    wireshark-qt = wireshark;
>  
>    # The GTK UI is deprecated by upstream. You probably want the QT version.
>    wireshark-gtk = throw "wireshark-gtk is not supported anymore. Use wireshark-qt or wireshark-cli instead.";
> -  wireshark-cli = wireshark.override { withQt = false; };
> +  wireshark-cli = wireshark.override {
> +    withQt = false;
> +    libpcap = libpcap.override { withBluez = false; };

Thanks, update.
