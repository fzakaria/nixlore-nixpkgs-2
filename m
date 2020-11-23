From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Mon, 23 Nov 2020 16:27:35 +0000
Message-ID: <101821.rc528834372@nixpkgs.nixlore.dev>
In-Reply-To: <101821.rc528596246@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev> <101821.rc528596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#discussion_r528834372
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -211,6 +211,7 @@ mapAliases ({
>    hicolor_icon_theme = hicolor-icon-theme; # added 2018-02-25
>    htmlTidy = html-tidy;  # added 2014-12-06
>    iana_etc = iana-etc;  # added 2017-03-08
> +  iasl = acpica-tools;  # added 2020-10-27

In this particular case I'd be hard stretched to think of a reason why the replacement wouldn't work.

iasl and acpica-tools are literally the same thing, we used to have two derivations built from the same source, it's just that the iasl derivation only kept one of the multiple built binaries, whereas acpica-tools kept all of them except iasl. The ${pkg}/bin/iasl is exactly the same for pkg = iasl and pkg = acpica-tools.

I won't push back any further if you don't think this explanation is convincing, I don't particularly feel strongly either way.
