From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: cleanup Adobe Flash Player
Date: Sun, 07 Feb 2021 23:27:38 +0000
Message-ID: <112335.rc571717989@nixpkgs.nixlore.dev>
In-Reply-To: <112335.rc571709452@nixpkgs.nixlore.dev>
References: <112335@nixpkgs.nixlore.dev> <112335.rc571709452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112335#discussion_r571717989
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -47,28 +46,28 @@ let
> [...]
> -            "jre"
> +            "enableVLC"
>              "icedtea"
> -            "enableGoogleTalkPlugin"
> -            "enableFriBIDPlugin"
> -            "enableBluejeans"
> -            "enableAdobeReader"
> +            "jre"

Do any of these still work? Those are all NPAPI plugins, right? Those haven't been working [for a while](https://support.mozilla.org/en-US/kb/npapi-plugins).

Not saying this should be part of this PR, just wondering if we should drop all of this other stuff like `enableGoogleTalk`, `enableAdobeReader`, etc. as well and if you'd be interested in doing this as a follow-up PR.
