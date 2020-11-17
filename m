From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Tue, 17 Nov 2020 14:43:32 +0000
Message-ID: <104054.rc525207761@nixpkgs.nixlore.dev>
In-Reply-To: <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r525207761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    maintainers = [ stdenv.lib.maintainers.abbe ];
> +    platforms = stdenv.lib.platforms.all;
> +
> +    homepage = "https://getmail6.org";
> +    inherit version;
> +    updateWalker = true;
> +    license = stdenv.lib.licenses.gpl2Plus;
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "A program for retrieving mail";
    homepage = "https://getmail6.org";
    updateWalker = true;
    license = licenses.gpl2Plus;
    platforms = platforms.all;
    maintainers = with maintainers; [ abbe ];
  };
```
