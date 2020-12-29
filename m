From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 12:48:27 +0000
Message-ID: <107878.rc549692081@nixpkgs.nixlore.dev>
In-Reply-To: <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev> <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#discussion_r549692081
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
> +  ];
> +
> +  src = fetchurl {
> +    # master from 2020-12-29
> +    url = "https://github.com/stenzek/duckstation/archive/dfa36e0.tar.gz";
> +    sha256 = "11fm3ri8nxwxd417k3c4w43kkcr60icwjzkddf1kfv7z6ljm3wii";
> +  };

Move this to the top, just after pname/version and before nativeBuildInputs.

```suggestion
  src = fetchFromGitHub {
    owner = "stenzek";
    repo = pname;
    rev = "dfa36e0fa72f08b478f6de82551eb90b7f6361e2";
    sha256 = "..."; # todo - you need to compute this
  };
```
