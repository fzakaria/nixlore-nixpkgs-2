From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 17:24:54 +0000
Message-ID: <113994.rc580437304@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r580437304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = version;
> +    sha256 = "10sjllhhcamswpa1wlim4mbm2zl4g804bwly5p4nmklg7n1v226g";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace setup.cfg \
> +        --replace "requests>=2.11.1,<2.25.0" "requests>=2.11.1,<=2.25.1" \
> +        --replace "cps = calibreweb:main" "calibre-web = calibreweb:main"

```suggestion
      --replace "requests>=2.11.1,<2.25.0" "requests>=2.11.1,<=2.26.0" \
      --replace "cps = calibreweb:main" "calibre-web = calibreweb:main"
```
