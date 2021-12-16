From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Thu, 16 Dec 2021 04:45:30 +0000
Message-ID: <150864.rc770221221@nixpkgs.nixlore.dev>
In-Reply-To: <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev> <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#discussion_r770221221
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  name = "libspatialaudio";
> +  src = fetchFromGitHub {
> +    owner = "videolabs";
> +    repo = "libspatialaudio";
> +    rev = "0.3.0";
> +    hash = "sha256-sPnQPD41AceXM4uGqWXMYhuQv0TUkA6TZP8ChxUFIoI=";
> +  };
> +  buildInputs = [ cmake libmysofa zlib ];

Build tools like `cmake` should go to `nativeBuildInputs`, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md.
