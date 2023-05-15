From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-notify: init at unstable-2022-11-29
Date: Mon, 15 May 2023 10:47:04 +0000
Message-ID: <229222.rc1193662465@nixpkgs.nixlore.dev>
In-Reply-To: <229222.patch.62d4e490d4c2@nixpkgs.nixlore.dev>
References: <229222@nixpkgs.nixlore.dev> <229222.patch.62d4e490d4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229222#discussion_r1193662465
X-GitHub-Login: mweinelt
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

```suggestion
  format = "other";
```

Move format just below version.
