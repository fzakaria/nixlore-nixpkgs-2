From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Mon, 23 Nov 2020 16:00:41 +0000
Message-ID: <101821.rc528813022@nixpkgs.nixlore.dev>
In-Reply-To: <101821.rc528596246@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev> <101821.rc528596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#discussion_r528813022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -211,6 +211,7 @@ mapAliases ({
>    hicolor_icon_theme = hicolor-icon-theme; # added 2018-02-25
>    htmlTidy = html-tidy;  # added 2014-12-06
>    iana_etc = iana-etc;  # added 2017-03-08
> +  iasl = acpica-tools;  # added 2020-10-27

Generally an error is thrown when the package is removed to notify the user of the removal. Otherwise their configs could throw errors which can be hard to track down. I would write in the message that ``acpica-tools`` is a drop in replacement and should work without any changes. The problem is that we don't know if it works in every use case and people could be surprised by the sudden change they where not informed about.
