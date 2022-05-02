From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Mon, 02 May 2022 21:07:32 +0000
Message-ID: <170952.rc863191486@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346652@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r863191486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +      --replace "/usr/share" "$out/share"
> +
> +    for file in config/firewall-{applet,config}.desktop.in; do
> +      substituteInPlace $file \
> +        --replace "/usr/bin/" "$out/bin/"
> +    done
> +
> +    patchShebangs --host src/gtk3_chooserbutton.py src/gtk3_niceexpander.py src/tests/python/

The tests actually get installed into $out. I think they are runtime tests to check if your firewalld is working correct.
