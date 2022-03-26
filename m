From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add espeak-ng support to brltty
Date: Sat, 26 Mar 2022 10:56:40 +0000
Message-ID: <136046.rc835751162@nixpkgs.nixlore.dev>
In-Reply-To: <136046.patch.8947899aaf93@nixpkgs.nixlore.dev>
References: <136046@nixpkgs.nixlore.dev> <136046.patch.8947899aaf93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136046#discussion_r835751162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
> @@ -46,7 +49,10 @@ stdenv.mkDerivation rec {
>      "--with-writable-directory=/run/brltty"
>      "--with-updatable-directory=/var/lib/brltty"
>      "--with-api-socket-path=/var/lib/BrlAPI"
> -  ];
> +  ] ++ lib.optional espeak-ngSupport [

This should be `optionals`, otherwise it will produce a list inside a list.
