From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add iim
Date: Sun, 21 Mar 2021 20:11:07 +0000
Message-ID: <91657.rc598330977@nixpkgs.nixlore.dev>
In-Reply-To: <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
References: <91657@nixpkgs.nixlore.dev> <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91657#discussion_r598330977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/iim/default.nix b/pkgs/applications/networking/irc/iim/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = builtins.fetchGit {
> +    url = "https://github.com/c00kiemon5ter/iim";
> +    rev = "220958e4e00156cbf67bf3cb4d60af25094f5428";
> +  };
> +
> +  buildPhase = "make iim CFLAGS='-D_GNU_SOURCE -std=c99 -Os -Wall -Wextra -pedantic'";
> +
> +  installPhase = "install -D iim $out/bin/iim";

```suggestion
  installPhase = ''
    install -D iim $out/bin/iim
  '';
```
