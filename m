From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: init at 0.8.0
Date: Mon, 14 Jun 2021 17:49:35 +0000
Message-ID: <125884.rc651154304@nixpkgs.nixlore.dev>
In-Reply-To: <125884.patch.afb3f23075f6@nixpkgs.nixlore.dev>
References: <125884@nixpkgs.nixlore.dev> <125884.patch.afb3f23075f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125884#discussion_r651154304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qxmpp/default.nix b/pkgs/development/libraries/qxmpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    gst-plugins-base
> +    gst-plugins-good
> +  ]);
> +  cmakeFlags = [
> +    "-DWITH_GSTREAMER=ON"
> +    "-DBUILD_EXAMPLES=false"
> +    "-DBUILD_TESTS=false"
> +  ];

```suggestion
  cmakeFlags = [
    "-DBUILD_EXAMPLES=false"
    "-DBUILD_TESTS=false"
  ] ++ lib.optionals withGstreamer [
    "-DWITH_GSTREAMER=ON"
  ];
```
