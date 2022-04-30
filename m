From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Sat, 30 Apr 2022 17:27:20 +0000
Message-ID: <170952.rc862378792@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346652@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862378792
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

🤔 I should probably add them to wrapPythonPrograms and try to run tests as part of building the package.
