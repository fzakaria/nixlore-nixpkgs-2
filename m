From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Wed, 11 May 2022 22:35:34 +0000
Message-ID: <169645.rc870806409@nixpkgs.nixlore.dev>
In-Reply-To: <169645.patch.40733622e731@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.patch.40733622e731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r870806409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [ libusb1 libedit curl gengetopt pcsclite openssl ];
> +
> +  # Can't find libyubihsm at runtime because of dlopen() in C code
> +  postPatch = ''
> +    substituteInPlace lib/yubihsm.c \
> +      --replace "libyubihsm_usb.so" "$out/lib/libyubihsm_usb.so" \
> +      --replace "libyubihsm_http.so" "$out/lib/libyubihsm_usb.so"

Should not this be libyubihsm_http?
