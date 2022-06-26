From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwgtk: 0.4 -> 0.6
Date: Sun, 26 Jun 2022 04:38:16 +0000
Message-ID: <177666.rc906754335@nixpkgs.nixlore.dev>
In-Reply-To: <177666.patch.ca3c595577ac@nixpkgs.nixlore.dev>
References: <177666@nixpkgs.nixlore.dev> <177666.patch.ca3c595577ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177666#discussion_r906754335
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iwgtk/default.nix b/pkgs/tools/networking/iwgtk/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ gtk3 ];
> +  buildInputs = [ gtk4 ];
>  
> -  makeFlags = [ "prefix=$(out)" ];
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=''" ];

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
