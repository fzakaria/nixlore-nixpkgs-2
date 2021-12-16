From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Thu, 16 Dec 2021 04:44:32 +0000
Message-ID: <150864.rc770220920@nixpkgs.nixlore.dev>
In-Reply-To: <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev> <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#discussion_r770220920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "videolabs";
> +    repo = "libspatialaudio";
> +    rev = "0.3.0";
> +    hash = "sha256-sPnQPD41AceXM4uGqWXMYhuQv0TUkA6TZP8ChxUFIoI=";
> +  };
> +  buildInputs = [ cmake libmysofa zlib ];
> +  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out .";

The `cmake` package contains a setup hook that should do something like this automatically.
