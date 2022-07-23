From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Sat, 23 Jul 2022 21:13:36 +0000
Message-ID: <182432.rc928165624@nixpkgs.nixlore.dev>
In-Reply-To: <182432.patch.7c302eb4e5fb@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.patch.7c302eb4e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r928165624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    description = "A browser using the SerenityOS LibWeb engine with a Qt GUI";
> +    homepage = "https://github.com/awesomekling/ladybird";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.x86_64 ++ platforms.i686;

```suggestion
    platforms = platforms.linux;
```
it is definitely not darwin compatible when .so's are references in preFixup.
