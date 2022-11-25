From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 17:24:43 +0000
Message-ID: <202015.rc1032618507@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1032137686@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1032137686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032618507
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,34 +1,42 @@
> [...]
> +      name = repo;
> +    })
> +  ];
> +
> +  sourceRoot = pname;
> +
> +  postPatch = ''
> +    sed -i '/MACOSX_BUNDLE/d' CMakeLists.txt

Neat, that's a lot clearer IMO.
