From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 14:52:50 +0000
Message-ID: <188993.rc959688353@nixpkgs.nixlore.dev>
In-Reply-To: <188993.rc959678887@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.rc959678887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959688353
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/spamassassin.nix b/nixos/modules/services/mail/spamassassin.nix
> @@ -22,23 +22,26 @@ in
> [...]
> -        description = ''
> +        description = lib.mdDoc ''
>            The SpamAssassin local.cf config
>  
>            If you are using this configuration:
> -            add_header all Status _YESNO_, score=_SCORE_ required=_REQD_ tests=_TESTS_ autolearn=_AUTOLEARN_ version=_VERSION_
> +
> +              add_header all Status _YESNO_, score=_SCORE_ required=_REQD_ tests=_TESTS_ autolearn=_AUTOLEARN_ version=_VERSION_

not sure? we mostly chose indentation over fences because these were indented to begin with, and to be honest indentation seems a lot more readable at a glance when reading the module source. we're not even sure the original author wanted to render this part as a dedicated code block rather than some indented lines (which docbook would've just eaten)
