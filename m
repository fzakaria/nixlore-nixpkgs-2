From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf1: init at 1.100.14
Date: Sat, 11 Mar 2023 16:37:37 +0000
Message-ID: <220665.rc1133117782@nixpkgs.nixlore.dev>
In-Reply-To: <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
References: <220665@nixpkgs.nixlore.dev> <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220665#discussion_r1133117782
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf1/default.nix b/pkgs/applications/misc/polar-bookshelf1/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://getpolarized.io/";
> +    description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.dansbandit ];
> +  };

```suggestion
  meta = {
    homepage = "https://getpolarized.io/";
    description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation";
    license = lib.licenses.gpl3Only;
    maintainers = [ lib.maintainers.dansbandit ];
    platforms = lib.platforms.linux;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```
