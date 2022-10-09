From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Sun, 09 Oct 2022 14:52:54 +0000
Message-ID: <194035.rc990798811@nixpkgs.nixlore.dev>
In-Reply-To: <194035.rc990775076@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.rc990775076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r990798811
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -39,8 +39,8 @@
>              concat('opt-',
>                translate(
>                  attr[@name = 'name']/string/@value,
> -                '*&lt; >[]:',
> -                '_______'
> +                '*&lt; >[]:&quot;',
> +                '________'

> Then that would have been a problem before.

Yes. But considering that I can build the manual locally, doesn't that mean that there are no breaking links?

> You'd have to define options."" = mkOption ... at the top level, which I don't think is something we have to worry about.

Even though it's just a theoretical problem, having e.g. `settings."foo.bar"` and `settings.foo.bar` defined would cause a conflict when removing the quotes, that's why I kept them.

Or am I misunderstanding your point? :)
