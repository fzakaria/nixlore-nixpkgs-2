From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listadmin: init at 2.73
Date: Fri, 13 Aug 2021 10:37:57 +0000
Message-ID: <133596.rc688416742@nixpkgs.nixlore.dev>
In-Reply-To: <133596.patch.53fc34dcf0dc@nixpkgs.nixlore.dev>
References: <133596@nixpkgs.nixlore.dev> <133596.patch.53fc34dcf0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133596#discussion_r688416742
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/listadmin/default.nix b/pkgs/applications/networking/listadmin/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    wrapProgram $out/bin/listadmin \
> +      --prefix PERL5LIB : "${with perl.pkgs; makePerlPath [
> +        HTMLParser LWP LWPUserAgent MIMEBase64 HTMLTagset
> +        HTTPMessage URI HTTPDate TryTiny TextReform
> +        IOSocketSSL NetSSLeay NetINET6Glue EncodeLocale
> +        LWPProtocolhttps NetHTTP
> +        ]}"

`makeFullPerlPath` will also recursively resolve dependencies. (Sorry - missed this first time around)

```suggestion
      --prefix PERL5LIB : "${with perl.pkgs; makeFullPerlPath [
        TextReform NetINET6Glue LWPProtocolhttps
        ]}"
```
