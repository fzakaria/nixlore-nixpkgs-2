From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnifalcon: init at 1.1
Date: Fri, 14 Aug 2020 09:06:40 +0000
Message-ID: <95355.rc470504645@nixpkgs.nixlore.dev>
In-Reply-To: <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
References: <95355@nixpkgs.nixlore.dev> <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95355#discussion_r470504645
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnifalcon/default.nix b/pkgs/development/libraries/libnifalcon/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "libnifalcon";
> +    repo = "libnifalcon";
> +    rev = "c1546ec8d9a94b3be7d74f8ba9f1a121a0ebb0c2";
> +    sha256 = "1gp2cf56rlnlw785vl90w6scpknajw2mdny26yqlx5yl277x9b9s";
> +  };
> +
> +  buildInputs = [ cmake libusb1 doxygen pkgconfig expat ];

Are these all needed as run-time dependencies?
Build-time dependencies should be declared as `nativeBuildInputs`
