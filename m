From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Sun, 22 Oct 2023 22:59:09 +0000
Message-ID: <259224.rc1367985074@nixpkgs.nixlore.dev>
In-Reply-To: <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1367985074
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      terminal = false;
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Patch OneDriveGUI.py so DIR_PATH points to shared files location
> +    substituteInPlace src/OneDriveGUI.py \

So @Janik-Haag made a good point about how you *in general* want to use `substituteInPlace` (and friends) rather than invoke sed directly, but in this case you run the risk of potentially substituting something unintended as this call is far less specific than what you did with sed.

I would personally just use something like this (untested):
```
sed -i src/OneDriveGUI.py \
  -e "s@^DIR_PATH =.*@DIR_PATH = '$out/share/OneDriveGUI@'"
