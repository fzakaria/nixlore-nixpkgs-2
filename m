From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Mon, 25 Apr 2022 17:08:36 +0000
Message-ID: <169645.rc857848760@nixpkgs.nixlore.dev>
In-Reply-To: <169645.rc855663892@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.rc855663892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r857848760
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-D0kXiwc+i6mKA4oHuHjgXUmLMsmY5o/VI+1aCWtNjC0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config cmake openssl help2man ];
> +
> +  buildInputs = [ libusb libedit curl gengetopt pcsclite ];
> +
> +  # help2man fails due to their cmake configuration

Thanks to what you said in Matrix, we have this working now. `-DCMAKE_SKIP_BUILD_RPATH=OFF` in the `cmakeFlags` was all it took. Thank you!
