From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 13:55:24 +0000
Message-ID: <202015.rc1032477246@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1032137686@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1032137686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032477246
X-GitHub-Login: fgaz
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

Won't this just break the file since it's deleting only `MACOSX_BUNDLE` instead of the entire line? Maybe we should just use a patch instead for more clarity?
