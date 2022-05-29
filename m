From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:36:54 +0000
Message-ID: <175128.rc884327182@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.fa285355ee3b@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.fa285355ee3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884327182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-aux/pandoc-filters/docbook-writer/html-elements.lua b/doc/build-aux/pandoc-filters/docbook-writer/html-elements.lua
> @@ -0,0 +1,11 @@
> [...]
> +
> +function RawInline(elem)
> +  if elem.format == 'html' and elem.text == '`' then
> +    return pandoc.RawInline('docbook', '<keycap>')
> +  elseif elem.format == 'html' and elem.text == '`' then
> +    return pandoc.RawInline('docbook', '</keycap>')
> +  end
> +end

Thats handy! We might also extract that and merge this already.
