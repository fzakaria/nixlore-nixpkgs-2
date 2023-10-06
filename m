From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nload: enable on darwin
Date: Fri, 06 Oct 2023 22:34:55 +0000
Message-ID: <258864.rc1349370753@nixpkgs.nixlore.dev>
In-Reply-To: <258864.rc1344753434@nixpkgs.nixlore.dev>
References: <258864@nixpkgs.nixlore.dev> <258864.rc1344753434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258864#discussion_r1349370753
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nload/default.nix b/pkgs/applications/networking/nload/default.nix
> @@ -20,9 +20,10 @@ stdenv.mkDerivation rec {
>        name = "nload-0.7.4-Eliminate-flicker-on-some-terminals.patch";
>        sha256 = "10yppy5l50wzpcvagsqkbyf1rcan6aj30am4rw8hmkgnbidf4zbq";
>      })
> -  ];
> +  ] ++ lib.optional stdenv.isDarwin ./macos.patch;

The another patch is available from MacPorts. Both apply with `extraPrefix = ""`.
