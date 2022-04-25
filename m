From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Mon, 25 Apr 2022 16:59:27 +0000
Message-ID: <169645.rc857841667@nixpkgs.nixlore.dev>
In-Reply-To: <169645.rc855663892@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.rc855663892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r857841667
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

I did, and it didn't seem to make a difference. My understanding is that `${CMAKE_CURRENT_BINARY_DIR}/` is the same expression as `./` in the end, so it's the same.

I like the `postInstall` solution, and if it's others do not consider it too much of a hack, I think it's worth merging.
