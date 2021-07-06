From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Tue, 06 Jul 2021 14:13:27 +0000
Message-ID: <129387.rc664594338@nixpkgs.nixlore.dev>
In-Reply-To: <129387.patch.6d8ce7e73f22@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.patch.6d8ce7e73f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r664594338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    description = "An open source camera stack and framework for Linux, Android, and ChromeOS";
> +    homepage = "https://libcamera.org";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ citadelcore ];
> +  };
> +
> +  # Fixes error on a deprecated declaration
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];

```suggestion
  dontWrapQtApps = true;

  # Fixes error on a deprecated declaration
  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];

  meta = with lib; {
    description = "An open source camera stack and framework for Linux, Android, and ChromeOS";
    homepage = "https://libcamera.org";
    license = licenses.bsd2;
    maintainers = with maintainers; [ citadelcore ];
  };
```
