From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sun, 28 Feb 2021 13:41:45 +0000
Message-ID: <114523.rc584297318@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584296538@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584296538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584297318
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "--with-tk=${tk}/lib"
> +    "--with-tkinclude=${tk.dev}/include"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = !isCross;
> +  checkInputs = lib.optionals (!isCross) [ dejagnu ];

I just tried removing the parenthesis, but they're required.
