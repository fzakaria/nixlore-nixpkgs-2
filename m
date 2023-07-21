From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Fri, 21 Jul 2023 15:03:14 +0000
Message-ID: <243062.rc1270783958@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1270783958
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +      tmpdir=$(mktemp -d)
> +      export out_link="$tmpdir/result"
> +      export serve="$tmpdir/serve"
> +      mkdir $serve
> +      export error_page_relative=error.html
> +      export error_page_absolute=$serve/$error_page_relative
> +      ${lib.getBin error_page}/bin/error_page 404 > $error_page_absolute

```suggestion
      ${lib.getBin error_page}/bin/error_page "rendering ..." > $error_page_absolute
```
