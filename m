From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musikcube: fix rpath for musikcube
Date: Mon, 25 Jul 2022 22:30:38 +0000
Message-ID: <182867.rc929358054@nixpkgs.nixlore.dev>
In-Reply-To: <182867.patch.2a57a34e41ce@nixpkgs.nixlore.dev>
References: <182867@nixpkgs.nixlore.dev> <182867.patch.2a57a34e41ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182867#discussion_r929358054
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -76,6 +76,11 @@ stdenv.mkDerivation rec {
>      "-DDISABLE_STRIP=true"
>    ];
>  
> +  postFixup = if stdenv.hostPlatform.isDarwin then ''
> +    install_name_tool -add_rpath $out/share/${pname} $out/share//${pname}/${pname}

Did you mean to have double slashes?
