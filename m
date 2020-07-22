From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ugrep: init at 2.4.1
Date: Wed, 22 Jul 2020 01:05:46 +0000
Message-ID: <93296.rc458474382@nixpkgs.nixlore.dev>
In-Reply-To: <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev> <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296#discussion_r458474382
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = {
> +    description = "Ultra fast grep with interactive query UI";
> +    homepage = "https://github.com/Genivia/ugrep";
> +    maintainers = with stdenv.lib.maintainers; [ numkem ];
> +    license = stdenv.lib.licenses.bsd3;
> +    platforms = stdenv.lib.platforms.all;
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "Ultra fast grep with interactive query UI";
    homepage = "https://github.com/Genivia/ugrep";
    maintainers = with maintainers; [ numkem ];
    license = licenses.bsd3;
    platforms = platforms.all;
  };
```
this is also more readable

not tested. please do if accepted
