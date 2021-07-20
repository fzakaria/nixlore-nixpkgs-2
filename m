From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: 0.0.16 -> 0.0.17
Date: Tue, 20 Jul 2021 12:27:34 +0000
Message-ID: <123257.rc673075318@nixpkgs.nixlore.dev>
In-Reply-To: <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev> <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257#discussion_r673075318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -1,66 +1,127 @@
> [...]
>      ./0003-Restart-executable.patch
> +    ./0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch
>    ];
>  
>    postPatch = ''
>      substituteInPlace libqtile/core/manager.py --subst-var-by out $out
>      substituteInPlace libqtile/pangocffi.py --subst-var-by glib ${glib.out}
>      substituteInPlace libqtile/pangocffi.py --subst-var-by pango ${pango.out}

```suggestion
    substituteInPlace libqtile/pangocffi.py \
      --subst-var-by glib ${glib.out} \
      --subst-var-by pango ${pango.out}
```
