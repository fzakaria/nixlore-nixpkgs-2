From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liboqs: init at 0.7.2
Date: Tue, 31 Jan 2023 08:25:33 +0000
Message-ID: <213588.rc1091589432@nixpkgs.nixlore.dev>
In-Reply-To: <213588.patch.b76807be004e@nixpkgs.nixlore.dev>
References: <213588@nixpkgs.nixlore.dev> <213588.patch.b76807be004e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213588#discussion_r1091589432
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liboqs/default.nix b/pkgs/development/libraries/liboqs/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-cwrTHj/WFDZ9Ez2FhjpRhEx9aC5xBnh7HR/9T+zUpZc=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ openssl ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"

Should this be conditional on `stdenv.hostPlatform.isStatic`? (Isn't it ON by default)
