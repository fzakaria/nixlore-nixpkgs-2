From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Thu, 13 Oct 2022 11:17:07 +0000
Message-ID: <194035.rc994511854@nixpkgs.nixlore.dev>
In-Reply-To: <194035.rc990775076@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.rc990775076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r994511854
X-GitHub-Login: roberth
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

I was more concerned about links from the web to the manual. Passing the internal validation will not detect such broken links.
It does appear that the impact is quite limited:

(`{+_+}` is git word diff syntax for "add underscore")

 - 138 ids relating to sr.ht such as `opt-services.sourcehut.settings.{+_+}sr.ht{+_+}.owner-name`
 - `opt-services.listmonk.database.settings.{+_+}app.notify_emails{+_+}`
 - `opt-services.listmonk.database.settings.{+_+}bounce.mailboxes{+_+}`
 - `opt-services.listmonk.database.settings.{+_+}privacy.domain_blocklist{+_+}`
 - `opt-services.listmonk.database.settings.{+_+}privacy.exportable{+_+}`
 - `opt-services.xserver.windowManager.{+_+}2bwm{+_+}.enable`

This seems like a small price to pay for a simpler and more injective id generating function.
