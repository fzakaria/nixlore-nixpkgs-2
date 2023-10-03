From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nload: enable on darwin
Date: Tue, 03 Oct 2023 21:19:04 +0000
Message-ID: <258864.rc1344753915@nixpkgs.nixlore.dev>
In-Reply-To: <258864.patch.9673ba41d3ec@nixpkgs.nixlore.dev>
References: <258864@nixpkgs.nixlore.dev> <258864.patch.9673ba41d3ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258864#discussion_r1344753915
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nload/default.nix b/pkgs/applications/networking/nload/default.nix
> @@ -20,9 +20,10 @@ stdenv.mkDerivation rec {
>        name = "nload-0.7.4-Eliminate-flicker-on-some-terminals.patch";
>        sha256 = "10yppy5l50wzpcvagsqkbyf1rcan6aj30am4rw8hmkgnbidf4zbq";
>      })
> -  ];
> +  ] ++ lib.optional stdenv.isDarwin ./macos.patch;
>  
>    buildInputs = [ ncurses ];
> +  nativeBuildInputs = [] ++ lib.optional stdenv.isDarwin autoreconfHook;

```suggestion
  nativeBuildInputs = lib.optional stdenv.isDarwin autoreconfHook;
```
