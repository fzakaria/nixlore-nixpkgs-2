From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 18 May 2021 09:48:28 +0000
Message-ID: <123046.rc634222332@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.95f2dc650d8c@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.95f2dc650d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r634222332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -r . $out/lib/paperless-ng
> +    chmod +x $out/lib/paperless-ng/src/manage.py
> +    makeWrapper $out/lib/paperless-ng/src/manage.py $out/bin/paperless-ng \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --prefix PATH : "${path}"

```suggestion
      --prefix PATH : path
```
