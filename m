From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Fri, 16 Apr 2021 17:08:51 +0000
Message-ID: <110900.rc615002363@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r615002363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i 's!/bin/bash!'"$(command -v bash)"'!' Makefile jiten/res/jmdict/Makefile
> +  '';
> +
> +  checkPhase = "make test";
> +
> +  postInstall = "rm $out/bin/jiten-gui";  # requires pywebview

```suggestion
  postInstall = ''
    # requires pywebview
    rm $out/bin/jiten-gui
  '';
```
