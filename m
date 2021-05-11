From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Quick patches
Date: Tue, 11 May 2021 15:23:43 +0000
Message-ID: <122578.rc630279689@nixpkgs.nixlore.dev>
In-Reply-To: <122578.patch.12d5b760ae51@nixpkgs.nixlore.dev>
References: <122578@nixpkgs.nixlore.dev> <122578.patch.12d5b760ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122578#discussion_r630279689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/skribilo/default.nix b/pkgs/tools/typesetting/skribilo/default.nix
> @@ -1,48 +1,62 @@
> [...]
> +    let
> +      guileVersion = lib.versions.majorMinor guile.version;
> +    in
> +    ''
> +      wrapProgram $out/bin/skribilo \
> +        --prefix GUILE_LOAD_PATH : "$out/share/guile/site/${guileVersion}:$GUILE_LOAD_PATH" \
> +        --prefix GUILE_LOAD_COMPILED_PATH : "$out/lib/guile/${guileVersion}/site-ccache:$GUILE_LOAD_COMPILED_PATH"
> +    '';

```suggestion
  postInstall = ''
      wrapProgram $out/bin/skribilo \
        --prefix GUILE_LOAD_PATH : "$out/share/guile/site/${lib.versions.majorMinor guile.version}:$GUILE_LOAD_PATH" \
        --prefix GUILE_LOAD_COMPILED_PATH : "$out/lib/guile/${lib.versions.majorMinor guile.version}/site-ccache:$GUILE_LOAD_COMPILED_PATH"
    '';
```
