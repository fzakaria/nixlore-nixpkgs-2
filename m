From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Sat, 21 Oct 2023 20:27:51 +0000
Message-ID: <259224.rc1367794058@nixpkgs.nixlore.dev>
In-Reply-To: <259224.rc1367775146@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.rc1367775146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1367794058
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      terminal = false;
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Patch OneDriveGUI.py so DIR_PATH points to shared files location
> +    sed -i "s|\(DIR_PATH = \)os.path.*|\1'$out/share/OneDriveGUI'|" src/OneDriveGUI.py

Many thanks for those helpful suggestions! I have implemented all of them and re-pushed a commit.
