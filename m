From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: Add CoreFoundation to buildInputs
Date: Mon, 21 Sep 2020 07:52:52 +0000
Message-ID: <98379.rc491850545@nixpkgs.nixlore.dev>
In-Reply-To: <98379.patch.3cb5d8ca8446@nixpkgs.nixlore.dev>
References: <98379@nixpkgs.nixlore.dev> <98379.patch.3cb5d8ca8446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98379#discussion_r491850545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -69,7 +70,7 @@ stdenv.mkDerivation rec {
>      libxslt
>      pkg-config
>      autoreconfHook
> -  ];
> +  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;

Did you mean to add it to `buildInputs`?
