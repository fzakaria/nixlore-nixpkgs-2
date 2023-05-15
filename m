From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-notify: init at unstable-2022-11-29
Date: Mon, 15 May 2023 23:23:18 +0000
Message-ID: <229222.rc1194449047@nixpkgs.nixlore.dev>
In-Reply-To: <229222.rc1193662465@nixpkgs.nixlore.dev>
References: <229222@nixpkgs.nixlore.dev> <229222.rc1193662465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229222#discussion_r1194449047
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sed -i \
> +      -e '/^NETWORKCTL = /c\NETWORKCTL = ["${systemd}/bin/networkctl"]' \
> +      -e '/^IWCONFIG = /c\IWCONFIG = ["${wirelesstools}/bin/iwconfig"]' \
> +      networkd-notify
> +  '';
> +
> +  # There is no setup.py, just a single Python script.
> +  format = "custom";

Oops, not sure where I got `"custom"` from...
