From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Misc static fixes
Date: Sun, 24 Apr 2022 20:47:26 +0000
Message-ID: <170115.rc857177382@nixpkgs.nixlore.dev>
In-Reply-To: <170115.patch.15f685808fa7@nixpkgs.nixlore.dev>
References: <170115@nixpkgs.nixlore.dev> <170115.patch.15f685808fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170115#discussion_r857177382
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs = [ check pam ];
> +  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ];

I think it would be _much_ more readable to write:

```suggestion
  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isStatic "-laudit";
```

It'd have to go to staging though, of course.  Do you need it urgently?
