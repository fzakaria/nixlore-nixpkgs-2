From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 12:27:42 +0000
Message-ID: <194518.rc987863203@nixpkgs.nixlore.dev>
In-Reply-To: <194518@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#discussion_r987863203
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librist/default.nix b/pkgs/os-specific/linux/librist/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ninja
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = "A library that can be used to easily add the RIST protocol to your application.";
> +    homepage = "https://code.videolan.org/rist/librist";
> +    license = with licenses; [ lgpl21Plus gpl2Plus ];

librist itself uses the BSD 2-clause license: https://code.videolan.org/rist/librist/-/blob/master/COPYING

However, there's a bunch of stuff in the `contrib` directory: https://code.videolan.org/rist/librist/-/tree/master/contrib ... Not sure how much of it ends up in the build, or how it's licensed.
