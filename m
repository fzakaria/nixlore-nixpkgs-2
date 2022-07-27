From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breath-theme: init at unstable-2022-12-22
Date: Wed, 27 Jul 2022 21:37:23 +0000
Message-ID: <183129.rc931602728@nixpkgs.nixlore.dev>
In-Reply-To: <183129.r1053254361@nixpkgs.nixlore.dev>
References: <183129@nixpkgs.nixlore.dev> <183129.r1053254361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183129#discussion_r931602728
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/breath/default.nix b/pkgs/data/themes/breath/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "Manjaro KDE default theme";
> +    homepage = "https://gitlab.manjaro.org/artwork/themes/breath";
> +    license = lib.licenses.cc-by-sa-40;
> +    maintainers = [ lib.maintainers.huantian ];
> +    platforms = lib.platforms.all;
> +  };

```suggestion
  meta = with lib; {
    description = "Manjaro KDE default theme";
    homepage = "https://gitlab.manjaro.org/artwork/themes/breath";
    license = lib.licenses.cc-by-sa-40;
    maintainers = with maintainers; [ huantian ];
  };
```

I'm assuming by "all platforms" you meant only Linux and MacOS? If yes, this line is not required and setting `all` here will only lead to broken builds on other systems. Another question is: if KDE is required as an input, will this work on MacOS?
