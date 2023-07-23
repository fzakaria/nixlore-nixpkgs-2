From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 23 Jul 2023 21:01:57 +0000
Message-ID: <238378.rc1271557530@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.67424e70c8a9@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.67424e70c8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1271557530
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst-ospell/default.nix b/pkgs/development/libraries/hfst-ospell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    libxmlxx
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +  ];
> +

```suggestion
  configureFlags = [
    "--without-libxmlpp"
    "--without-tinyxml2"
  ];
```
This fixes build on darwin. See https://github.com/hfst/hfst-ospell/issues/48#issuecomment-546535653
