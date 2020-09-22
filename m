From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weather: cleanups, enable on all Unix platforms
Date: Tue, 22 Sep 2020 14:36:17 +0000
Message-ID: <98442.rc492786807@nixpkgs.nixlore.dev>
In-Reply-To: <98442.patch.e05feccc4680@nixpkgs.nixlore.dev>
References: <98442@nixpkgs.nixlore.dev> <98442.patch.e05feccc4680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98442#discussion_r492786807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/weather/default.nix b/pkgs/applications/misc/weather/default.nix
> @@ -1,41 +1,46 @@
> [...]
> +    installShellFiles
> +    pythonPackages.wrapPython
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

```suggestion
  # Upstream doesn't provide a setup.py or a like, so we follow:
  # http://fungi.yuggoth.org/weather/doc/install.rst#id3
  installPhase = ''
```
