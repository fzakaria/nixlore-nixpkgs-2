From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.12 -> 19.03.13
Date: Mon, 26 Oct 2020 14:00:54 +0000
Message-ID: <101752.rc511981685@nixpkgs.nixlore.dev>
In-Reply-To: <101752.rc511977848@nixpkgs.nixlore.dev>
References: <101752@nixpkgs.nixlore.dev> <101752.rc511977848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101752#discussion_r511981685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -38,6 +38,8 @@ rec {
>          rev = containerdRev;
>          sha256 = containerdSha256;
>        };
> +      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgconfig ];
> +      buildInputs = oldAttrs.buildInputs ++ [ libseccomp ];

Sure, in this case it would not compile without the additional inputs (giving errors related to each of them).
