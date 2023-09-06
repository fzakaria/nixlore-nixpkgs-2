From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Wed, 06 Sep 2023 13:21:49 +0000
Message-ID: <253578.rc1317275846@nixpkgs.nixlore.dev>
In-Reply-To: <253578.patch.cbe40c63c0b8@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev> <253578.patch.cbe40c63c0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#discussion_r1317275846
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/normcap/default.nix b/pkgs/applications/graphics/normcap/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    # Test
> +    toml
> +    pytest-qt
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|PySide6-Essentials = "6.5.1"||' pyproject.toml

Use `substituteInPlace` instead.
https://nixos.org/manual/nixpkgs/stable/#fun-substitute
