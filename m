From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 23 Jul 2023 21:03:53 +0000
Message-ID: <238378.rc1271557737@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.22f9b7b27941@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.22f9b7b27941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1271557737
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvoikko/default.nix b/pkgs/development/libraries/libvoikko/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://voikko.puimula.org/";
> +    description = "Finnish language processing library";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ lurkki ];
> +    platforms = platforms.unix;
> +    # Ofborg build error
> +    broken = stdenv.isDarwin;

```suggestion
    platforms = platforms.unix;
```
Darwin build is OK now, since hfst-ospell fixed.
