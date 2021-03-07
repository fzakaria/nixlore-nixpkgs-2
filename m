From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxkb: init at 0.9.0
Date: Sun, 07 Mar 2021 17:37:38 +0000
Message-ID: <115323.rc589062970@nixpkgs.nixlore.dev>
In-Reply-To: <115323.patch.c52c5cde0fab@nixpkgs.nixlore.dev>
References: <115323@nixpkgs.nixlore.dev> <115323.patch.c52c5cde0fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115323#discussion_r589062970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gxkb/default.nix b/pkgs/applications/misc/gxkb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1fmppvpfz8rip71agsc464fdz423qw0xy8i3pcic14cy5gcwh069";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  buildInputs = [ gtk3 libwnck3 libxklavier ] ++ (lib.optional appindicatorSupport libayatana-appindicator-gtk3);
> +
> +  configureFlags = [ (lib.optionalString appindicatorSupport  "--enable-appindicator=yes") ];

```suggestion
  configureFlags = lib.optional appindicatorSupport "--enable-appindicator=yes";
```
