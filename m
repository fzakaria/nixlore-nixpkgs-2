From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Wed, 12 Apr 2023 06:06:07 +0000
Message-ID: <220465.rc1163662128@nixpkgs.nixlore.dev>
In-Reply-To: <220465.rc1163545987@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.rc1163545987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1163662128
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    requests
> +    packaging
> +    djvulibre
> +    ];
> +
> +  preConfigure = ''
> +    rm ./djvu/dllpath.py # remove broken test for windows
> +  '';

I misread this line as I didn't think I needed to add the `CheckPhase`. Seems to be working now.

https://github.com/NixOS/nixpkgs/blob/349da1b760492c494244800200e7c0619b58d4fc/doc/languages-frameworks/python.section.md?plain=1#L749
