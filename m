From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Fri, 22 Apr 2022 06:04:01 +0000
Message-ID: <169645.rc855792882@nixpkgs.nixlore.dev>
In-Reply-To: <169645.rc855663892@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.rc855663892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r855792882
X-GitHub-Login: jtojnar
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

Did you try to replace `./` with `${CMAKE_CURRENT_BINARY_DIR}/` in https://github.com/Yubico/yubihsm-shell/blob/ac13b3b571a61bb4705a7bfbca1969bbbcd9e0ca/cmake/help2man.cmake#L8, then?

For the record, the following does work for me:

```
  postInstall = ''
    help2man "$out/bin/yubihsm-auth"
  '';
```
