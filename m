From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maturin: 0.10.4 -> 0.10.6
Date: Fri, 21 May 2021 19:21:43 +0000
Message-ID: <123867.rc637168692@nixpkgs.nixlore.dev>
In-Reply-To: <123867.patch.604ea22f42d3@nixpkgs.nixlore.dev>
References: <123867@nixpkgs.nixlore.dev> <123867.patch.604ea22f42d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123867#discussion_r637168692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
> @@ -5,26 +5,27 @@
> [...]
> -  cargoSha256 = "113i7a5hpz7qch45wwapp53ixvgssnlxm0810yjicxp3k61ak30j";
> +  cargoHash = "sha256-xLT3QeLDZnPrW1rCa0E1DrCYiqhb04o3vdi8pdJdWJQ=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = lib.optional stdenv.isLinux dbus
> -    ++ lib.optional stdenv.isDarwin Security;
> +    ++ lib.optional stdenv.isDarwin [ Security libiconv ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
```
