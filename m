From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Thu, 04 Aug 2022 19:40:19 +0000
Message-ID: <185090.rc938185270@nixpkgs.nixlore.dev>
In-Reply-To: <185090.patch.5094590ad5d9@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.patch.5094590ad5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r938185270
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-test-flask-ext-imports.patch";
> +      url = "https://github.com/jpvanhal/flask-basicauth/commit/23f57dc1c3d85ea6fc7f468e8d8c6f19348a0a81.patch";
> +      sha256 = "sha256-njUYjO0TRe3vr5D0XjIfCNcsFlShbGxtFV/DJerAKDE=";
> +    })
> +  ];

I think it's more logical to add patches right after the source.

```suggestion
    patches = [
    (fetchpatch {
      name = "fix-test-flask-ext-imports.patch";
      url = "https://github.com/jpvanhal/flask-basicauth/commit/23f57dc1c3d85ea6fc7f468e8d8c6f19348a0a81.patch";
      sha256 = "sha256-njUYjO0TRe3vr5D0XjIfCNcsFlShbGxtFV/DJerAKDE=";
    })
  ];
  
  propagatedBuildInputs = [ flask ];
```
