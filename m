From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 23 Jul 2023 21:17:56 +0000
Message-ID: <238378.rc1271559129@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1271559129
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hfst/default.nix b/pkgs/development/python-modules/hfst/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python bindings for HFST";
> +    homepage = "https://github.com/hfst/hfst";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ lurkki ];
> +    # Ofborg build error
> +    broken = stdenv.isDarwin;

```suggestion
```
Darwin build is OK now, but some tests failed, so `doCheck = !stdenv.isDarwin;` required as workaround.
