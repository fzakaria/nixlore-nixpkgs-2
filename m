From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Tue, 09 Feb 2021 00:36:54 +0000
Message-ID: <102318.rc572481092@nixpkgs.nixlore.dev>
In-Reply-To: <102318.patch.1eb1fbe92625@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev> <102318.patch.1eb1fbe92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#discussion_r572481092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ''
> +  + lib.optionalString (!docs) ''
> +    sed "/^subdir('doc')$/d" -i meson.build
> +  '';
> +
> +  outputs = [ "out" "dev" ] ++ lib.optional docs "devdoc";
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ]

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ]
```
